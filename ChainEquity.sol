// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title Chain Equity Token
 * @dev Implementation of the Chain Equity Token (CET) representing ownership in an unlisted chain company.
 * This contract uses ERC20 for divisibility and standard transferability, and Ownable for regulatory control.
 */
contract ChainEquityToken is ERC20, Ownable {
    
    /**
     * @dev Constructor that gives msg.sender (the deployer/company entity) all of existing tokens.
     * Sets the name and symbol of the token.
     */
    constructor() ERC20("ChainEquityToken", "CET") Ownable(msg.sender) {
        // Assume the total initial equity is 1,000,000 shares.
        // All initial shares are minted to the deployer (the company structure/SPV).
        _mint(msg.sender, 1000000 * 10 ** decimals());
    }

    /**
     * @dev Issues new shares (tokens) to a specified address.
     * Only the owner (company entity) can call this function, ensuring centralized compliance and control.
     * @param to The address to receive the new shares.
     * @param amount The amount of shares to issue.
     */
    function issueNewShares(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }

    /**
     * @dev Allows shareholders to burn their own tokens.
     * This can represent a company buyback of shares or a reduction in total equity.
     * @param amount The amount of shares to burn.
     */
    function burnShares(uint256 amount) public {
        _burn(msg.sender, amount);
    }
}

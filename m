From: "andyrichardson" <andyrichardson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Auto generation of VSCODE packages
Date: Wed, 06 Jan 2021 13:18:46 +0000
Message-ID: <108583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108583
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## About

Hey there 👋 

So currently it looks like the process to get a vscode extension into nixpkgs is as follows:

 - Manually add `buildVscodeMarketplaceExtension` entry with package name, publisher, version an checksum
 - Following that, all packages can be auto updated (version and checksum) via a script

Any particular reason we don't have a script to fetch all (or the top 1000) packages from the vscode marketplace and populate them?

Happy to help out with this if this is something that would be accepted 👍

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108583

From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: foundry
Date: Sat, 24 Jun 2023 16:44:18 +0000
Message-ID: <239614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239614
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Foundry is one of the main development frameworks for Solidity smart contracts, available as a suite of binaries written in Rust.

> Foundry is a blazing fast, portable and modular toolkit for Ethereum application development written in Rust.

They have a "foundryup" binary that acts as its own package manager, but that's not compatible with flakes etc. afaik.

There are instructions to build from source in cargo that might make it easier to create a package.

https://book.getfoundry.sh/getting-started/installation#building-from-source

**Metadata**

* homepage URL: https://getfoundry.sh/ https://book.getfoundry.sh/ 
* source URL: https://github.com/foundry-rs/foundry
* license: mit, apache
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239614

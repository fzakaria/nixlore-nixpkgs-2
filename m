From: "dark-ether" <dark-ether@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.cabal2nix: build against latest Cabal(-syntax) version to support newer syntax
Date: Thu, 16 Feb 2023 11:00:12 +0000
Message-ID: <232423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232423
X-GitHub-Login: dark-ether
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when creating a project via cabal init -n it generates the cabal file with the latest version of the cabal standard. when running cabal 2nix in with a cabal file generated this way it doesn't produce a nix derivation

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232423

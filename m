From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross.*.buildPackages.haskell.compiler: gmp is not available from package db
Date: Tue, 03 Jan 2023 14:11:59 +0000
Message-ID: <208878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208878
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means that outside of `stdenv` (where `gmp` gets propagated), GHC cross compilers can't link gmp successfully.

Relevant snippet (the same also in the other expressions):

https://github.com/NixOS/nixpkgs/blob/eb2c544db9886081065b59afca021a23f62ebb0e/pkgs/development/compilers/ghc/common-hadrian.nix#L360-L362

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208878

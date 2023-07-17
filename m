From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc 9.6 - foundation patch doesn't compile
Date: Mon, 17 Jul 2023 14:40:00 +0000
Message-ID: <243984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243984
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The patch [here](https://github.com/NixOS/nixpkgs/blob/79e00681e2f273a68af5dd55c8ea819706a69b9a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix#L127C4-L127C62) apparently is incompatible with the version of `foundation` pulled in by `hackage`. 

### Steps To Reproduce

- depend on `foundation`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243984

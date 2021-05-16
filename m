From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The haskell writer is broken on darwin
Date: Sun, 16 May 2021 11:27:36 +0000
Message-ID: <123228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123228
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<https://hydra.nixos.org/build/142598199/nixlog/17>
```
[1 of 1] Compiling Main             ( tmp.hs, tmp.o )
Linking tmp ...
ghc: could not execute: otool
builder for '/nix/store/xpg9hph30xg174bi2h3j25jnjawly6ms-test_haskell.drv' failed with exit code 1
```
**To Reproduce**
```
nix-build -A tests.writers
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123228

From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-21.05` seems to have advanced without expected store paths in the cache
Date: Sat, 20 Nov 2021 01:18:19 +0000
Message-ID: <146719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146719
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
❯ nix build --json --derivation github:nixos/nixpkgs/nixos-21.05#legacyPackages.x86_64-linux.cachix     
[12/0/241 built] building primitive-0.7.1.0 (buildPhase): [ 3 of 13] Compiling Data.Primitive.Array ( Data/Primitive/Array.hs, dist/build/Data/Primitive/Array.o, dist/build/Dat^error: interrupted by the user
```

Why? I've gone to effort to make sure I'm not waiting on GHC to get cachix, and yet here I am, watching CI jobs balloon because they're going to take a few hours to build Haskell.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146719

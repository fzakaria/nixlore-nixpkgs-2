From: "KensoDev" <KensoDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Upgrade to the latest version of Node18
Date: Wed, 22 Mar 2023 19:52:21 +0000
Message-ID: <222603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222603
X-GitHub-Login: KensoDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Upgrade node 18 to the latest version available.

## Things done
```
nix-build -E 'with import <nixpkgs> { }; callPackage ./pkgs/development/web/nodejs/update.nix { majorVersion = "18"; }' 
/nix/store/ll82slvlqahf27wk65xabdnxv02cldj3-update-nodejs
```
This is the output from that command sequence.

I searched the pulls and could not find a pull that does the same thing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/222603
base-commit: 7bd3cc447c52b3f3786174b362c6da63c796d387

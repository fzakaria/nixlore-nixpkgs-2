From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: assaultcube: should be unfree instead of zlib
Date: Sat, 01 May 2021 09:56:05 +0000
Message-ID: <121381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121381
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The [assaultcube package](https://github.com/NixOS/nixpkgs/blob/nixos-20.09/pkgs/games/assaultcube/default.nix) states the license is zlib, however that seems to apply only to the game engine, not to the whole game. Per [website](https://assault.cubers.net/docs/license.html) (as [linked from the repo](https://github.com/assaultcube/AC#redistribution)) AssaultCube has a custom freeware license, prohibiting, among other things, commercial use. This package should be marked unfree. (Or can non-commercial can be considered `unfreeRedistributable`? I wouldn't risk.)

**Notify maintainers**
@bignaux 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: assaultcube
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121381

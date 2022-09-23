From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/direnv: init
Date: Fri, 23 Sep 2022 20:42:57 +0000
Message-ID: <192667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192667
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

[nix-direnv](https://github.com/nix-community/nix-direnv) is surprisingly annoying to configure correctly, due to it needing both system-wide adjustments (`nix.conf` changes), but also user-wide adjustments (telling direnv to load nix-direnv using ~/.config/direnv/direnvrc).

This module puts an end to that, allowing a [direnv](https://direnv.net/) + nix-direnv installation with just

```nix
{
  programs.direnv.enable = true;
}
```

Currently this module comes with nix-direnv enabled by default and there's no way to turn it off. If there ever is a need to only enable direnv without nix-direnv we can do that in another PR. I don't need that myself.

Ping @zimbatm @Mic92 @bbenne10 

###### Things done

- [x] Tested the module

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192667
base-commit: b27e246858ce2f43189ab1768aeff9fae02a66ff

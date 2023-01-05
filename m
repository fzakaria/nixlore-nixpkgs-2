From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: matterhorn unavailable due to brick-skylighting being broken
Date: Thu, 05 Jan 2023 14:04:11 +0000
Message-ID: <209170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209170
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behaviour:
1. build `matterhorn`

### Build log
failing due to `haskellPackages.brick-skylighting` being marked as broken

### Additional context
brick-skylighting_1_0 is also broken, not sure if that's a viable alternative anyway

### Notify maintainers
the matterhorn listed maintainer isn't active (i did notify them out-of-band a while ago)

not sure who to ping for general haskell maintenance, going by CODEOWNERS:
@maralorn because you seem to be actively doing haskell stuff

brick-skylighting(_1_0) itself doesn't have a listed maintainer

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.80, NixOS, 23.05 (Stoat), 23.05.git.b89822b1452`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos-21.11pre301044.87807e64a5e, nixos-hardware"`
 - channels(evils): `"home-manager, nixpkgs, nixos-unstable"`
 - nixpkgs: `/home/evils/.nix-defexpr/channels/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209170

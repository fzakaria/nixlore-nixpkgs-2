From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't run JetBrains products.
Date: Thu, 14 Oct 2021 12:12:24 +0000
Message-ID: <141625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141625
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running any of the JetBrains products fails silently (visually).

### Additional context
I am running the unstable version of all of them.

### Notify maintainers

@edwtjo @mic92

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.05.3740.ce7a1190a0f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210922_bcd73eb`
 - channels(me): `"nixos-21.05.3740.ce7a1190a0f, nixos-unstable-21.11pre322215.9bf75dd50b7"`
 - channels(root): `"nixos-21.05.3740.ce7a1190a0f, nixos-unstable-21.11pre322215.9bf75dd50b7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Log output of `pycharm`:
https://hastebin.com/igibafiqan.sql

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: jetbrains.clion, jetbrains.idea-ultimate, jetbrains.pycharm-professional, jetbrains.webstorm
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141625

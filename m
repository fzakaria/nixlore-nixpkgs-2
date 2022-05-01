From: "peng1999" <peng1999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sumneko-lua-language-server fails to build in nixos-nightly
Date: Sun, 01 May 2022 09:02:08 +0000
Message-ID: <171108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171108
X-GitHub-Login: peng1999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
sumneko-lua-language-server fails to build in nixos-nightly

### Steps To Reproduce
Steps to reproduce the behavior:
`nix-shell -p sumneko-lua-language-server`

### Expected behavior
sumneko-lua-language-server is build

### Screenshots
[the build log](https://github.com/NixOS/nixpkgs/files/8598566/build.log)

### Notify maintainers

@ModdedGamers @sei40kr

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05pre372961.e10da1c7f54`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos"`
 - channels(pgw): `"home-manager-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171108

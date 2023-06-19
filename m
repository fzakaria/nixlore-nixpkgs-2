From: "DanielSiepmann" <DanielSiepmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add git to phpactor neovim plugin
Date: Mon, 19 Jun 2023 05:50:32 +0000
Message-ID: <238520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238520
X-GitHub-Login: DanielSiepmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`:checkhealth` reports git is missing:
```
- WARNING Git not detected. Some operations which would have been better scoped to your project repository will now include vendor paths.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install phpactor as neovim plugin
2. Execute `:checkhealth` within neovim

### Expected behavior
I'd expect "Diagnostics" only shows "OK" no "Warning"

### Additional context
I guess adding `git` to `buildInputs` should work?

### Notify maintainers

@ryantm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/a4q5glbxrskhibmhn59yqjfcid1i0h1y-nix-info
copying path '/nix/store/a4q5glbxrskhibmhn59yqjfcid1i0h1y-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-150-generic, Ubuntu, 20.04.6 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(daniels): `"home-manager, nixpkgs, phps"`
 - nixpkgs: `/home/daniels/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238520

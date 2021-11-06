From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovim's `withRuby` option seems to be a no-op
Date: Sat, 06 Nov 2021 04:16:19 +0000
Message-ID: <144830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144830
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On the `programs.neovim` module, `withRuby` seems to be a no-op (I didn't find any other reference of `withRuby` usage except where it is defined: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/neovim.nix#L41).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Ctrl+F here for `withRuby`: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/neovim.nix#L41

### Expected behavior
There should be a usage somewhere of `withRuby` in this module besides its declaration.

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers

@teto

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.13-xanmod1-cacule, NixOS, 21.05.20211101.372e59d (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - channels(root): `"nixos-20.09.3124.2118cf551b9"`
 - nixpkgs: `/nix/store/w1kgp6j8n0w46q5d5a2d3zmas4g4xr28-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144830

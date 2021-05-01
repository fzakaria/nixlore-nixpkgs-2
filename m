From: "dgbuckley" <dgbuckley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim fails to build with pynvim-0.4.3
Date: Sat, 01 May 2021 21:26:41 +0000
Message-ID: <121438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121438
X-GitHub-Login: dgbuckley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Neovim fails to build with the error:

```
error: pynvim-0.4.3 not supported for interpreter python2.7
```

### Steps to reproduce

Run `nix build ./#neovim` on master.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.2, NixOS, 21.05.20210426.801720a (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(root): `"nixos-21.03pre265961.891f607d530"`
 - channels(dbuckley): `""`
 - nixpkgs: `/nix/store/9fj0vhs7cwi7aam911vdrsjccmxd0b2m-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121438

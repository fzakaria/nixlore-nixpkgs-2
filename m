From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim plugins built with `vimUtils.buildVimPlugin` require a `pname` attribute
Date: Sat, 01 Oct 2022 12:47:26 +0000
Message-ID: <193903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193903
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Vim plugins built with `vimUtils.buildVimPlugin` now require a `pname` attribute, because otherwise the evaluation of `vim-utils.nix` will fail with `attribute 'pname' missing`

### Expected behavior
The `name` attribute should be enough

### Notify maintainers
- @teto

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.11, NixOS, 22.11 (Raccoon), 22.11.20220929.c4d0026`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(mangoiv): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193903

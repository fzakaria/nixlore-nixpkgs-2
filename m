From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [cargo-binutils] Failed to execute tool: xxx, No such file or directory.
Date: Wed, 20 Oct 2021 06:30:03 +0000
Message-ID: <142304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142304
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Some binary of `pkgs.cargo-binutils` cannot execute,
(like `rust-readobj` & `rust-objdump`), with exit code 101.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the package `cargo-binutils`.
2. Exec command `rust-readobj` or `rust-objdump`
3. It will show error log & exit with code 101.

### Additional context
I install Rust by using https://github.com/oxalica/rust-overlay,
but `cargo-binutils` from nixpkgs. I suspect it has something to do with this.

### Notify maintainers
@Stupremee 

### Metadata
```console
~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.12, NixOS, 21.05.20211019.8fe3b97 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - channels(root): `"agenix, nixos-21.05.3801.83667ff60a8, nixos-hardware, nixos-unstable-21.11pre323079.2cf9db0e3d4"`
 - channels(vanilla): `"home-manager, nixpkgs-21.11pre323079.2cf9db0e3d4"`
 - nixpkgs: `/home/vanilla/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142304

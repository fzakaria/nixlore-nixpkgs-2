From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qemu: symbol lookup error for FT_Get_Transform on guix
Date: Fri, 07 Apr 2023 09:05:42 +0000
Message-ID: <225133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225133
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On nixpkgs-unstable on GuixSD, `qemu-system-*` shows the following error, e.g.

```console
$ qemu-system-x86_64 
qemu-system-x86_64: symbol lookup error: /nix/store/0zcwhj24c06a6wjp8r4ry4k0rvkzyrib-harfbuzz-7.0.1/lib/libharfbuzz.so.0: undefined symbol: FT_Get_Transform
```

### Steps To Reproduce

Steps to reproduce the behavior:
1. Set up nix on GuixSD, using nixpkgs-unstable channel
2. Drop into `nix-shell -p qemu`
3. Run any of `qemu-system-*`

### Expected behavior

qemu launches successfully

### Notify maintainers

@edolstra and @alyssais

### Metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.2.7-gnu, Guix System, noversion, nobuild`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.5.1`
- nixpkgs: `/home/cnx/Sauces/nixpkgs`

Local checkout points to branch nixpkgs-unstable of remote https://github.com/NixOS/nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225133

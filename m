From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glib fails to build for aarch64-linux
Date: Sun, 27 Nov 2022 23:12:34 +0000
Message-ID: <203363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203363
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *glib* for `aarch64-linux` with `nix-build -E '(import <nixpkgs> { crossSystem = "aarch64-linux" ; }).glib'`

### Build log
[gist](https://gist.github.com/very-good-fish/67c64f19c49c9166ab14e7a65ea50eb4)

### Additional context

### Notify maintainers
@bobby285271 @hedning @dasj19 @maxeaubrey @lovek323 @7c6f434c

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.76-1.fc32.qubes.x86_64, Debian GNU/Linux, 11 (bullseye), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(user): `"nixos-22.05.4338.695b3515251, nixpkgs-23.05pre429856.b45ec953794"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/user/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203363

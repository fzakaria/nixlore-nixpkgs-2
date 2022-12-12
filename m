From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncdu 2.2.1 on darwin in 22.11 channel
Date: Mon, 12 Dec 2022 04:41:39 +0000
Message-ID: <205713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205713
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build ncdu

### Build log
```
error(compilation): clang failed with stderr: /private/tmp/nix-build-ncdu-2.2.1.drv-0/ncdu-2.2.1/src/ncurses_refs.c:5:10: fatal error: 'curses.h' file not found
...
./src/main.zig:14:11: error: C import failed
const c = @cImport(@cInclude("locale.h"));
```

### Notify maintainers
@pSub @SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.1`
 - channels(viraptor): `"home-manager-21.11.tar.gz, nixpkgs-22.11-darwin, unstable"`
 - channels(root): `"nixpkgs-22.11-darwin"`
 - nixpkgs: `/Users/viraptor/.nix-defexpr/channels/nixpkgs````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205713

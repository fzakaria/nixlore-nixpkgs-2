From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build nixUnstable 2.5pre20211126
Date: Mon, 06 Dec 2021 02:41:09 +0000
Message-ID: <148829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148829
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I cannot build nixUnstable 2.5pre20211126 on my aarch64-darwin machine.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Attempt to build `nixUnstable` 2.5pre20211126 in latest `nixpkgs-unstable`

### Expected behavior

For it to build.

### Additional context

```
  GEN    doc/manual/nix.json
  GEN    doc/manual/conf-file.json
libc++abi: libc++abi: terminating with uncaught exception of type nix::SysError: error: getting status of /System/Library/LaunchDaemons/com.apple.oahd.plist: Operation not permittedterminating with uncaught exception of type nix::SysError: error: getting status of /System/Library/LaunchDaemons/com.apple.oahd.plist: Operation not permitted

/nix/store/wr5w17nxl5y1lrw7rp3dcjf4w51xj8yx-bash-5.1-p8/bin/bash: line 1: 27545 Abort trap: 6           env -i HOME=/dummy NIX_CONF_DIR=/dummy NIX_SSL_CERT_FILE=/dummy/no-ca-bundle.crt NIX_STATE_DIR=/dummy /nix/store/8y8qnipjn9yfrwj0jyygiarq9kx311xz-nix-2.5pre20211126_55275fc/bin/nix __dump-args > doc/manual/nix.json.tmp
/nix/store/wr5w17nxl5y1lrw7rp3dcjf4w51xj8yx-bash-5.1-p8/bin/bash: line 1: 27546 Abort trap: 6           env -i HOME=/dummy NIX_CONF_DIR=/dummy NIX_SSL_CERT_FILE=/dummy/no-ca-bundle.crt NIX_STATE_DIR=/dummy /nix/store/8y8qnipjn9yfrwj0jyygiarq9kx311xz-nix-2.5pre20211126_55275fc/bin/nix show-config --json --experimental-features nix-command > doc/manual/conf-file.json.tmp
make: *** [doc/manual/local.mk:59: doc/manual/conf-file.json] Error 134
make: *** Waiting for unfinished jobs....
make: *** [doc/manual/local.mk:55: doc/manual/nix.json] Error 134
```

### Notify maintainers

@edolstra @lovesegfault @Artturin (who bumped it in c192da17cc4d87460664d72c1a845647d4b6e46b)

### Metadata

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.1.0, macOS 12.0.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(winter): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ypirn5v82ry7q8j8s089cx246w1k4gg3-source`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148829

From: "kyleconroy" <kyleconroy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bazel-watcher
Date: Wed, 06 Sep 2023 20:39:17 +0000
Message-ID: <253706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253706
X-GitHub-Login: kyleconroy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. `nix-build -A bazel-watcher`

### Build log

https://gist.github.com/kyleconroy/ff7de358868ddc33e4803392c8f947d4

### Additional context

The builds are also failing on Hydra

- https://hydra.nixos.org/job/nixpkgs/trunk/bazel-watcher.aarch64-darwin
- https://hydra.nixos.org/job/nixpkgs/trunk/bazel-watcher.x86_64-darwin

### Notify maintainers

@kalbasit 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
warning: ignoring untrusted substituter 'https://devenv.cachix.org', you are not a trusted user.
Run `man nix.conf` for more information on the `substituters` configuration option.
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/x51zvbgb5ymr7bmpcc34x3rh7v949f4l-nix-info
copying path '/nix/store/x51zvbgb5ymr7bmpcc34x3rh7v949f4l-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253706

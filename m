From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kitty fails to launch
Date: Fri, 05 May 2023 22:16:11 +0000
Message-ID: <230218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230218
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Kitty terminal fails to launch. When run from the cli, it just hangs and produces no output.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Upgrade nixos unstable to commit 1a411f23ba299db155a5b45d5e145b85a7aafc42 or later
2. Attempt to launch kitty terminal

### Expected behavior

Kitty works as it did before.

### Additional context

This behavior started when I upgraded nixos from [937a9d1ee7b1351d8c55fff6611a8edf6e7c1c37 to 1a411f23ba299db155a5b45d5e145b85a7aafc42](https://github.com/NixOS/nixpkgs/compare/937a9d1ee7b1351d8c55fff6611a8edf6e7c1c37...1a411f23ba299db155a5b45d5e145b85a7aafc42).
My full nixos config can be found here https://git.sr.ht/~zethra/nixcfg.

### Notify maintainers

Kitty hasn't changed in these commits so something else must be the cause.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/l20acklwzc2ppm9qpx7p5xldqwv98a19-nix-info
copying path '/nix/store/l20acklwzc2ppm9qpx7p5xldqwv98a19-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.26, NixOS, 23.05 (Stoat), 23.05.20230502.1a411f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(sasha): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230218

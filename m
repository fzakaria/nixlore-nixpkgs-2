From: "rvanlaar" <rvanlaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: quickbms
Date: Sat, 18 Mar 2023 16:58:37 +0000
Message-ID: <221875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221875
X-GitHub-Login: rvanlaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix-shell -p quickbms

### Build log

https://gist.github.com/rvanlaar/decc031474bfb7fa67523e9e1cec27a0


### Notify maintainers

@samuelgrf 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/4l09rh46bvvp84d8xm879zrqkix4cyy1-nix-info
copying path '/nix/store/4l09rh46bvvp84d8xm879zrqkix4cyy1-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.0-35-generic, Ubuntu, 22.04.2 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(roland): `"nixpkgs"`
 - nixpkgs: `/home/roland/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221875

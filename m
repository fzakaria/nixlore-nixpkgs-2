From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Vmware Workstation
Date: Tue, 28 Mar 2023 02:36:59 +0000
Message-ID: <223476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223476
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Run `nix-build -A vmware-workstation`

### Build log

[gist](https://gist.github.com/WolfangAukang/dffe5de0f4a654e45e117e2f6f5b5f7f)

### Additional context

It is complaining about missing `libcrypt.so.1`. Building from [this commit](https://github.com/NixOS/nixpkgs/commit/ca46c51067ede8a3e257b5b818fb1315a6579ff8) on master

### Notify maintainers

@deinferno
@cawilliamson

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
·> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.19, NixOS, 23.05 (Stoat), 23.05.20230312.5a1dc8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223476

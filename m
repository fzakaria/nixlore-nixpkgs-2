From: "kristofferkoch" <kristofferkoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dvc: Won't build with enableGoogle=true
Date: Fri, 07 Oct 2022 10:48:43 +0000
Message-ID: <194914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194914
X-GitHub-Login: kristofferkoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `dvc.override { enableGoogle = true; }`

### Build log
```
...
ERROR: Could not find a version that satisfies the requirement pathspec<0.10.0,>=0.9.0 (from dvc) (from versions: none)
ERROR: No matching distribution found for pathspec<0.10.0,>=0.9.0
```
### Notify maintainers
@CMCDragonkai @fabaff

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.11-200.fc36.x86_64, Fedora Linux, 36 (Workstation Edition), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(kek): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/kek/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194914

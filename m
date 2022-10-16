From: "MordragT" <MordragT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: s3fs fails build because of no matching fsspec
Date: Sun, 16 Oct 2022 21:43:53 +0000
Message-ID: <196321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196321
X-GitHub-Login: MordragT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install dvc with aws integration

### Build log
```
ERROR: Could not find a version that satisfies the requirement fsspec==2022.8.2 (from s3fs) (from versions: none)
       > ERROR: No matching distribution found for fsspec==2022.8.2
```

### Additional context
I am running nixos on the unstable branch.

### Notify maintainers
@costrouc
@teh 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.68, NixOS, 22.11 (Raccoon), 22.11.20220926.62228cc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Probably fsspec needs an update to 2022.8.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196321

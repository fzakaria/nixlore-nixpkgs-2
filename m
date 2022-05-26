From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: argocd-autopilot: FATAL failed to build bootstrap manifests: failed running kustomization
Date: Thu, 26 May 2022 18:58:59 +0000
Message-ID: <174782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174782
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `argocd-autopilot repo bootstrap`
```
FATAL failed to build bootstrap manifests: failed running kustomization: accumulating resources: accumulation err='accumulating resources from 'manifests/base': evalsymlink failure on '/home/bbigras/auto-pilot2292030908/manifests/base' : lstat /home/bbigras/auto-pilot2292030908/manifests: no such file or directory': evalsymlink failure on '/home/bbigras/auto-pilot2292030908/manifests/base' : lstat /home/bbigras/auto-pilot2292030908/manifests: no such file or directory
```
### Expected behavior

### Screenshots

### Additional context

### Notify maintainers

@sagikazarmark @bryanasdev000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.39, NixOS, 22.05 (Quokka), 22.05.20220516.1d7db1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-21.11pre299825.d8079260a30"`
 - nixpkgs: `/run/current-system/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174782

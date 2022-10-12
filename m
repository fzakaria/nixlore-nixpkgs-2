From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deno 1.26.1 fails to build on aarch64-linux
Date: Wed, 12 Oct 2022 20:15:02 +0000
Message-ID: <195716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195716
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build .#legacyPackages.aarch64-linux.deno` on master

### Build log
https://gist.github.com/jmbaur/99338e5432f62212c12f7d1557fe2327

### Additional context
The issue is posted on deno's repo: https://github.com/denoland/deno/issues/16207

### Notify maintainers

@06kellyjac

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.14, NixOS, 22.11 (Raccoon), 22.11.20221011.285e77e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/7xlnfnx4pc3bv0kp719jr1r8jbsxkv54-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195716

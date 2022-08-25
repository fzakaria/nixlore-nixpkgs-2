From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Frog cannot launch
Date: Thu, 25 Aug 2022 22:40:09 +0000
Message-ID: <188331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188331
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`gnome-frog` crashes, even when installed into the system.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix shell "nixpkgs#gnome-frog" -c frog

### Expected behavior
Program doesn’t crash

### Notify maintainers
@foo-dogsquared

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.2, NixOS, 22.11 (Raccoon), 22.11.20220824.f034b56`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos, nixpkgs"`
 - channels(anselmschueler): `""`
 - nixpkgs: `/nix/store/nzjbgdb2air9pq73qrqz9m5bs5zchm50-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188331

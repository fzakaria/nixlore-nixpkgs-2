From: "singron" <singron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flexget requires transmission-rpc>=4.1.4,<5.0.0
Date: Mon, 02 Oct 2023 01:16:44 +0000
Message-ID: <258504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258504
X-GitHub-Login: singron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When flexget starts up, it crashes with this error: `transmission-rpc module version mismatch, requiring transmission-rpc>=4.1.4,<5.0.0`. The version of transmission-rpc in nixpkgs is currently 7.x.x.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Write a flexget config that uses transmission.
2. Run `flexget execute`.

### Expected behavior
Flexget runs normally.

### Notify maintainers
@eyJhb (transmission-rpc)
@marsam (flexget)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-19.09.2520.289466dd6a1"`
 - nixpkgs: `/nix/store/jamn7l7wd7jdissjkmmr224b46997pck-9f4iw3v2fih584fnhsgaz6gl5682331p-nixpkgs-src`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258504

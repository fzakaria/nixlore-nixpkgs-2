From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Plasma Wayland not launching with Mesa 23
Date: Mon, 27 Mar 2023 02:51:11 +0000
Message-ID: <223331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223331
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Related: https://github.com/NixOS/nixpkgs/pull/217883

### Additional context
CPU: AMD Ryzen 7 4800HS
GPU: (integrated)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.7-zen1, NixOS, 23.05 (Stoat), 23.05.20230326.a0be54d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - nixpkgs: `/nix/store/k8k2v1mf59d3gw32gbw15213jvag79af-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223331

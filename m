From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zlib: Version 1.2.12 does not produce a shared object when cross-compiled
Date: Sat, 23 Apr 2022 19:53:01 +0000
Message-ID: <170002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170002
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The current master version of zlib does not produce a shared object when used in a cross-compilation environment. Reverting to `1.2.11` fixes the issue.

Might be related to https://github.com/madler/zlib/issues/617

cc/ @Ericson2314 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.111, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(root): `"nixos-21.05.2549.a1007637cea, home-manager-21.05, nixos-unstable-21.11pre304920.dd98b100651"`
 - channels(giulio): `""`
 - nixpkgs: `/nix/store/zvgn5cr40albrwmfzzn1mhffgfbs8yzl-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170002

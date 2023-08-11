From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: azure-cli
Date: Fri, 11 Aug 2023 14:12:08 +0000
Message-ID: <248539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248539
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build . -A azure-cli`

### Build log

https://gist.github.com/katexochen/738e12e2b64308fb931a91d3b811eb61


### Notify maintainers

@akechishiro
@jonringer

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.3, NixOS, 23.11 (Tapir), 23.11.20230711.f240619`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(katexochen): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/6w0n7ivwnbvfh32xw3cb0yrvdw3l4q89-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248539

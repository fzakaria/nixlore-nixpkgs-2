From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tesseract4 fails to build on M1 Mac (macos 11.6)
Date: Tue, 26 Oct 2021 23:07:44 +0000
Message-ID: <143059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143059
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Tesseract4 Fails to build on M1 Mac.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p tesseract4`

### Notify maintainers

@viric @earvstedt @erikarvstedt 

### Metadata

```console
~ % nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.6.0, macOS 11.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre-rc1`
 - channels(nils): `"nixos-unstable-21.11pre324423.34ad3ffe08a, nixpkgs-21.11pre325145.a3f85aedb1d"`
 - nixpkgs: `/Users/nils/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143059

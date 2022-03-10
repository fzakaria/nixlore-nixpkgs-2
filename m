From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mate-utils pulls inkscape to the system
Date: Thu, 10 Mar 2022 18:33:32 +0000
Message-ID: <163590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163590
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It seems, inkscape is a build-only dependency of mate-utils, but wrapGAppHook makes it a runtime dependency

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install mate-utils

### Expected behavior
mate-utils doesn't pull inkscape

### Notify maintainers
@johannesloetzsch @romildo

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.8-zen1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0pre20220221_caf5172`
 - channels(root): `"nixos-22.05pre338578.a2e281f5770"`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163590

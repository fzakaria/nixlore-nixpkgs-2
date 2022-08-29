From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qpdf fails to cross-compile
Date: Mon, 29 Aug 2022 21:46:07 +0000
Message-ID: <188867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188867
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build .#pkgsCross.aarch64-multiplatform.qpdf`

### Build log
```
checking for "/dev/urandom"... configure: error: cannot check for file existence when cross compiling
```

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.132, NixOS, 22.05 (Quokka), 22.05.20220728.9370544`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(yvesf): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188867

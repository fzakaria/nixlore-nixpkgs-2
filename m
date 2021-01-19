From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sysklogd doesn't build against musl-libc
Date: Tue, 19 Jan 2021 04:43:40 +0000
Message-ID: <109892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109892
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
sysklogd fails to build when built against musl-libc

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -A pkgsMusl.sysklogd`

**Expected behavior**
Package should build.

**Notify maintainers**
no maintainers, because apparently this is ancient.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.54, NixOS, 20.03.2685.977000f149b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20200721_ff314f1`
 - channels(root): `"nixos-20.03.2685.977000f149b, nixos-unstable-20.09pre236721.840c782d507, nixpkgs-unstable-20.09pre237004.76f2e271a2e"`
 - channels(pjjw): `"home-manager, nixos-21.03pre263901.68398d2dd50, nixpkgs-21.03pre264143.7d71001b796, nixpkgs-unstable-21.03pre264143.7d71001b796"`
 - nixpkgs: `/home/pjjw/.nix-defexpr/channels/nixpkgs`

```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: sysklogd
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109892

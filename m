From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: automatically updating lxqt fails
Date: Tue, 15 Dec 2020 00:17:34 +0000
Message-ID: <106935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106935
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Automatically updating `lxqt` fails with the error message shown below.

``` console
$ nix-shell --show-trace  maintainers/scripts/update.nix --argstr path lxqt
error: while evaluating the attribute 'shellHook' of the derivation 'nixpkgs-update-script' at /alt/nixpkgs/maintainers/scripts/update.nix:187:3:
while evaluating the attribute 'text' of the derivation 'packages.json' at /alt/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'updateScript.attrPath' at /alt/nixpkgs/pkgs/desktops/lxqt/libsysstat/default.nix:30:3:
cannot coerce an integer to a string, at /alt/nixpkgs/maintainers/scripts/update.nix:57:76
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.12, NixOS, 21.03pre257780.e9158eca70a (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-21.03pre257780.e9158eca70a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106935

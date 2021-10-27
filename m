From: "schmensch" <schmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong license for multimc package
Date: Wed, 27 Oct 2021 17:20:43 +0000
Message-ID: <143193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143193
X-GitHub-Login: schmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The multimc package has the wrong license, it's not GPLv2, but Apache 2.0.

These licenses are not compatible with each other.

### Steps to reproduce

Check the multimc license on search.nixos.org.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.75, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11pre324423.34ad3ffe08a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143193

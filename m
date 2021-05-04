From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calibre-web fails to build on unstable
Date: Tue, 04 May 2021 16:50:42 +0000
Message-ID: <121717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121717
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I just updated my flakes input, and noticed that `calibre-web` now fails to build.

Here's an extract from the build log https://pastebin.com/XpyV3w5t.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.30, NixOS, 21.05.20210426.8e4fe32 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

The actual revision used by my flakes: 7cb76200088f45cd24a9aa67fd2f9657943d78a4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121717

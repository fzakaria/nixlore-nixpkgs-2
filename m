From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remmina won't start
Date: Tue, 15 Jun 2021 15:44:56 +0000
Message-ID: <126964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126964
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nixos.remmina hangs at startup on a clean profile:

~> remmina
Load modules from /nix/store/11rf5xqclqwd2snr7b0fixmiifvcr26x-remmina-1.4.13/lib/remmina/plugins
Remmina plugin glibsecret (type=Secret) has been registered, but is not yet initialized/activated. The initialization order is 2000.
^C

**To Reproduce**
Steps to reproduce the behavior:
1. install nixos.remmina
2. start remmina

**Expected behavior**
remmina starts up

**Notify maintainers**
@melsigl @ryantm 

**Metadata**
~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.10, NixOS, 21.05.961.1f91fd10406 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"home-manager-20.09, nixos-21.05.961.1f91fd10406, nixos-hardware, nixos-unstable-21.11pre294801.432fc2d9a67"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126964

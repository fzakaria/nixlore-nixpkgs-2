From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add GDM option to hide users list
Date: Mon, 20 Sep 2021 09:58:44 +0000
Message-ID: <138627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138627
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'd like to have a NixOS option to make GNOME Display Manager (GDM) hide the list of users that it shows on its log-in screen. This sounds simple enough ([1](https://help.gnome.org/admin/system-admin-guide/stable/login-userlist-disable.html.en), [2](https://www.suse.com/support/kb/doc/?id=000018584)), and I wrote [a patch](https://github.com/8573/nixpkgs/commit/f121f7eccbafb44905e0b77858e465927ffbb173), but I don't understand DConf or know what I'm doing with this GNOME stuff, nor do I know how to test a patch to a NixOS module.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.62-hardened1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre313614.09cd65b33c5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138627

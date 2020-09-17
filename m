From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't install plasma: undefined variable 'colord-kde'
Date: Thu, 17 Sep 2020 01:31:31 +0000
Message-ID: <98142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98142
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to install plasma as a desktop manager results in the following error:

```
error: undefined variable 'colord-kde' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/desktop-managers/plasma5.nix:312:55
(use '--show-trace' to show detailed location information)
```

### Steps to reproduce

1. use nixos-unstable channel
2. add `services.xserver.desktopManager.plasma5.enable = true;` to your config
3. run `nixos-rebuild switch`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.59, NixOS, 20.09pre239318.c59ea8b8a0e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre243434.e0759a49733"`
 - channels(kaine): `"home-manager-20.03, nixos-unstable-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98142

From: "Turakar" <Turakar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NBD: TLS Support
Date: Tue, 19 Jul 2022 18:05:19 +0000
Message-ID: <182119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182119
X-GitHub-Login: Turakar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Thank you for packaging NBD! However, the current NBD package does not have TLS support. Is it possible to add TLS support to the compile process?


### Steps to reproduce
Set `programs.nbd.enable = true` and try to connect to an TLS-enabled server.


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.55, NixOS, 22.05 (Quokka), 22.05.1789.3eb3df0dfbf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182119

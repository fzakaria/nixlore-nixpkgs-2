From: "3rd" <3rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unbased paranoid thoughts about packages being fetched over HTTP
Date: Sat, 22 Jan 2022 10:53:07 +0000
Message-ID: <156157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156157
X-GitHub-Login: 3rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
While setting up NixOS on a new computer and watching the logs I was surprised to see the installer trying to fetch a driver package from **Microsoft** over **HTTP**. Needless to say, that make the whole ordeal seem like a child's play, as no amount of sane configuration or post hardening can guarantee anything when any script kiddie and his grandma can MITM you during the setup.
 
That being said, what would be the way to:
- Figure out where that package is coming from?
- Figure out if it was actually downloaded over HTTP and where it ended up being installed (other than doing the setup again)?

Image:
![](https://i.imgur.com/x5pbLa8.jpg)

### Steps to reproduce

- Regular LUKS installation on a Thinkpad X1 Carbon 8th Gen.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-22.05pre347261.6d8215281b2, nixos-stable-20.09.4407.1c1f5649bb9"`
 - channels(user): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156157

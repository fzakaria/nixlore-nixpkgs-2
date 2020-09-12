From: "vy-let" <vy-let@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update Swift to 5.3
Date: Sat, 12 Sep 2020 20:05:06 +0000
Message-ID: <97859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97859
X-GitHub-Login: vy-let
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to work on a project using the [Vapor framework][vapor], whose stable versions require at least Swift 5.2. The current version in nixpkgs [is still 5.1][one]. I've tried to do the legwork of upgrading Swift in nixpkgs myself, but I'm not familiar enough with the Swift codebase and have quickly found myself in over my head!

In any case, I'd like to be able to use the current version of Swift without resorting to their docker images, and I'm happy to help out any way I can.


### Steps to reproduce

N/A

## Technical details

`nix-shell -p nix-info --run "nix-info -m"`:

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.61, NixOS, 20.03.2862.925ae0dee63 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2862.925ae0dee63, home-manager-20.03, nixos-hardware"`
 - channels(mistress): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`




[vapor]: https://github.com/vapor/vapor
[one]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/swift/default.nix#L38

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97859

From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.sponsorblock: replace update script with nix-update
Date: Mon, 28 Nov 2022 01:12:11 +0000
Message-ID: <203371.rc1033048723@nixpkgs.nixlore.dev>
In-Reply-To: <203371.patch.fe0257891bbc@nixpkgs.nixlore.dev>
References: <203371@nixpkgs.nixlore.dev> <203371.patch.fe0257891bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203371#discussion_r1033048723
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock.nix b/pkgs/applications/video/mpv/scripts/sponsorblock.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenvNoCC, fetchFromGitHub, fetchpatch, python3 }:
> +{ lib, stdenvNoCC, fetchFromGitHub, fetchpatch, nix-update-script, python3 }:

> [Arguments should be listed in the order they are used, with the exception of lib, which always goes first.](https://nixos.org/manual/nixpkgs/unstable/#sec-syntax)

```suggestion
{ lib, stdenvNoCC, fetchFromGitHub, fetchpatch, python3, nix-update-script }:
```

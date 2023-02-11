From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dosbox-staging: 0.78.1 -> 0.80.1
Date: Sat, 11 Feb 2023 01:40:36 +0000
Message-ID: <215686.rc1103472302@nixpkgs.nixlore.dev>
In-Reply-To: <215686.patch.d8b83ecc3ac5@nixpkgs.nixlore.dev>
References: <215686@nixpkgs.nixlore.dev> <215686.patch.d8b83ecc3ac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215686#discussion_r1103472302
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-staging/default.nix b/pkgs/applications/emulators/dosbox-staging/default.nix
> @@ -1,39 +1,42 @@
> -{ lib
> -, stdenv
> -, fetchFromGitHub
> -, SDL2
> -, SDL2_net
> -, alsa-lib
> +{ alsa-lib

That was not the idea...

lib, stdenv and the fetchers go first; the others go in alphabetical order.

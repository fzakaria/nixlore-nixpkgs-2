From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tunnelx: init at 2023-07-nix
Date: Thu, 13 Jul 2023 16:50:14 +0000
Message-ID: <239739.rc1262821481@nixpkgs.nixlore.dev>
In-Reply-To: <239739.rc1244403225@nixpkgs.nixlore.dev>
References: <239739@nixpkgs.nixlore.dev> <239739.rc1244403225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239739#discussion_r1262821481
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/tunnelx/default.nix b/pkgs/applications/gis/tunnelx/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, fetchgit
> +, survex
> +, makeWrapper
> +, bash
> +, coreutils
> +}:
> +
> +stdenv.mkDerivation rec {

Or if it is really needed, you should use the `finalAttrs` pattern.

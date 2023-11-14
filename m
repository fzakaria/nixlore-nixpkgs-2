From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salmon: init at 1.10.2
Date: Tue, 14 Nov 2023 22:29:00 +0000
Message-ID: <253179.rc1393388196@nixpkgs.nixlore.dev>
In-Reply-To: <253179.patch.dcb93f2776c3@nixpkgs.nixlore.dev>
References: <253179@nixpkgs.nixlore.dev> <253179.patch.dcb93f2776c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253179#discussion_r1393388196
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libstaden-read/package.nix b/pkgs/by-name/li/libstaden-read/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +, fetchFromGitHub
> +, gcc
> +, bzip2
> +, xz
> +, zlib
> +}:
> +
> +stdenv.mkDerivation rec {

Same comment about `finalAttrs`.

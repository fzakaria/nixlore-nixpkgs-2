From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small fixups
Date: Sun, 12 Feb 2023 23:39:19 +0000
Message-ID: <215860.rc1103897193@nixpkgs.nixlore.dev>
In-Reply-To: <215860.patch.cb534023c0ee@nixpkgs.nixlore.dev>
References: <215860@nixpkgs.nixlore.dev> <215860.patch.cb534023c0ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215860#discussion_r1103897193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-staging/default.nix b/pkgs/applications/emulators/dosbox-staging/default.nix
> @@ -20,22 +25,17 @@
> [...]
> -, SDL2_image
> -, SDL2_net
>  , speexdsp
> -, stdenv
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (self: {

By convention we call ``self`` here ``finalAttrs``. We should stick to that for consistency.

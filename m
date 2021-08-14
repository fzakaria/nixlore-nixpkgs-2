From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif.
Date: Sat, 14 Aug 2021 22:50:37 +0000
Message-ID: <134067.rc689000929@nixpkgs.nixlore.dev>
In-Reply-To: <134067.patch.91a60cfdbf77@nixpkgs.nixlore.dev>
References: <134067@nixpkgs.nixlore.dev> <134067.patch.91a60cfdbf77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134067#discussion_r689000929
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/grace/default.nix b/pkgs/tools/graphics/grace/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    platforms = platforms.linux ++ platforms.darwin;
> +    license = licenses.gpl2Only;
> +      # GNU GENERAL PUBLIC LICENSE
> +
> +      # Version 2, June 1991
> +
> +      # Copyright (C) 1989, 1991 Free Software Foundation, Inc.
> +      # 59 Temple Place - Suite 330, Boston, MA  02111-1307, USA

These comments need to be removed too

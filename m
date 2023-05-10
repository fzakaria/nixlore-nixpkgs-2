From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireworld: init at unstable-2023-05-09
Date: Wed, 10 May 2023 16:59:59 +0000
Message-ID: <230963.rc1190183859@nixpkgs.nixlore.dev>
In-Reply-To: <230963.rc1190173213@nixpkgs.nixlore.dev>
References: <230963@nixpkgs.nixlore.dev> <230963.rc1190173213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230963#discussion_r1190183859
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/wireworld/default.nix b/pkgs/games/wireworld/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +, love
> +, makeWrapper
> +, makeDesktopItem
> +, copyDesktopItems
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "Wireworld";

yeah you right, I forgot to make it lowercase. Will change that.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poppler: 21.06.1 -> 22.01.0
Date: Sun, 23 Jan 2022 16:27:49 +0000
Message-ID: <149570.rc790299679@nixpkgs.nixlore.dev>
In-Reply-To: <149570.rc790287828@nixpkgs.nixlore.dev>
References: <149570@nixpkgs.nixlore.dev> <149570.rc790287828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149570#discussion_r790299679
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -82,6 +82,13 @@ stdenv.mkDerivation rec {
>        stripLen = 1;
>        extraPrefix = "share/extensions/";
>      })
> +
> +    # Fix build with Poppler 21.11.0.
> +    # https://gitlab.com/inkscape/inkscape/-/commit/5724c21b9cb7b6176a7b36ca24068b148c817e82

That was supposed to link to https://gitlab.com/inkscape/inkscape/-/merge_requests/3622

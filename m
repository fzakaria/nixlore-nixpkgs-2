From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal-next: init at unstable-2022-07-10
Date: Mon, 25 Jul 2022 20:43:27 +0000
Message-ID: <182862.rc929282410@nixpkgs.nixlore.dev>
In-Reply-To: <182862.rc929275362@nixpkgs.nixlore.dev>
References: <182862@nixpkgs.nixlore.dev> <182862.rc929275362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182862#discussion_r929282410
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fractal-next/default.nix b/pkgs/applications/networking/instant-messengers/fractal-next/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +, libshumate
> +, wrapGAppsHook4
> +, gobject-introspection
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fractal-next";
> +  version = "837b56978474fe512469805844b8ee234587499a";

Done

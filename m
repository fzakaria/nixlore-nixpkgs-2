From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-icons: 2017-03-16 -> 2021-02-24
Date: Thu, 25 Feb 2021 10:34:27 +0000
Message-ID: <114276.rc582723349@nixpkgs.nixlore.dev>
In-Reply-To: <114276.patch.8a89af81d140@nixpkgs.nixlore.dev>
References: <114276@nixpkgs.nixlore.dev> <114276.patch.8a89af81d140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114276#discussion_r582723349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/nixos-artwork/icons.nix b/pkgs/data/misc/nixos-artwork/icons.nix
> @@ -1,13 +1,25 @@
> [...]
> +  nativeBuildInputs = [
> +    imagemagick
> +  ];
> +
> +  makeFlags = [
> +    "DESTDIR=${placeholder "out"}"
> +    "prefix="
> +  ];

This package is missing meta.

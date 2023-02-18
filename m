From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ploticus: Fix PREFAB settings, add test
Date: Sat, 18 Feb 2023 19:20:44 +0000
Message-ID: <216926.rc1111100116@nixpkgs.nixlore.dev>
In-Reply-To: <216926.patch.c7e4b3c96929@nixpkgs.nixlore.dev>
References: <216926@nixpkgs.nixlore.dev> <216926.patch.c7e4b3c96929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216926#discussion_r1111100116
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/ploticus/default.nix b/pkgs/tools/graphics/ploticus/default.nix
> @@ -10,25 +10,32 @@
> [...]
> +
>      # Use gd from Nixpkgs instead of the vendored one.
>      # This is required for non-ASCII fonts to work:
>      # https://ploticus.sourceforge.net/doc/fonts.html
>      ./use-gd-package.patch
>    ];
>  
> +  postPatch = ''

Ideally, this would go next to the other hooks, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.

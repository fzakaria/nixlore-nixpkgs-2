From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cleanups
Date: Wed, 03 Mar 2021 19:16:24 +0000
Message-ID: <114932.rc586709440@nixpkgs.nixlore.dev>
In-Reply-To: <114932.rc586101737@nixpkgs.nixlore.dev>
References: <114932@nixpkgs.nixlore.dev> <114932.rc586101737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114932#discussion_r586709440
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sawfish/default.nix b/pkgs/applications/window-managers/sawfish/default.nix
> @@ -26,13 +27,27 @@ stdenv.mkDerivation rec {
> [...]
> +    libICE
> +    libSM
> +    libXinerama
> +    libXrandr
> +    libXtst
> +    pango
> +    rep-gtk
> +  ];

When I use it, the configurations fails by not finding `rep`.

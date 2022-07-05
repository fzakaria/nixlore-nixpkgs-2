From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solaar: 1.1.3 -> 1.1.4 and clean up
Date: Tue, 05 Jul 2022 04:00:31 +0000
Message-ID: <180191.rc913366955@nixpkgs.nixlore.dev>
In-Reply-To: <180191.patch.cce5385de5f6@nixpkgs.nixlore.dev>
References: <180191@nixpkgs.nixlore.dev> <180191.patch.cce5385de5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180191#discussion_r913366955
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/solaar/default.nix b/pkgs/applications/misc/solaar/default.nix
> @@ -4,26 +4,27 @@
> [...]
>      repo = "Solaar";
>      rev = version;
> -    hash = "sha256-6z22MnhUL9Da3G7UDmZsBAi2gHLNpiFEwe+pAtnP91s=";
> +    hash = "sha256-nDfVF7g0M54DRpkH1rnZB8o+nCV4A6b1uKMOMRQ3GbI=";
>    };
>  
> -  nativeBuildInputs = [ wrapGAppsHook gdk-pixbuf ];
> -  buildInputs = [ libappindicator librsvg ];

Both gdk-pixbuf and librsvg are required. I validated that removing either one results in the "Found an icon but could not load it. Most likely gdk-pixbuf does not provide SVG support." error.

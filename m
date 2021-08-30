From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kakoune: 2020.09.01 -> 2021.08.28
Date: Mon, 30 Aug 2021 14:45:59 +0000
Message-ID: <136125.rc698551857@nixpkgs.nixlore.dev>
In-Reply-To: <136125.rc698079799@nixpkgs.nixlore.dev>
References: <136125@nixpkgs.nixlore.dev> <136125.rc698079799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136125#discussion_r698551857
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/default.nix b/pkgs/applications/editors/kakoune/default.nix
> @@ -1,18 +1,18 @@
> [...]
>      owner = "mawww";
>      rev = "v${version}";
> -    sha256 = "091qzk0qs7hql0q51hix99srgma35mhdnjfd5ncfba1bmc1h8x5i";
> +    sha256 = "13kc68vkrzg89khir6ayyxgbnmz16dhippcnw09hhzxivf5ayzpy";
>    };
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ ncurses asciidoc docbook_xsl libxslt ];
> +  buildInputs = [ asciidoc docbook_xsl libxslt ];

Oh cool. I don't fully understand what these were there for in the first place (perhaps related to the wrapper that does something with the docs?) but at least it seems to build and execute without.

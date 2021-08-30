From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kakoune: 2020.09.01 -> 2021.08.28
Date: Mon, 30 Aug 2021 14:46:10 +0000
Message-ID: <136125.rc698552021@nixpkgs.nixlore.dev>
In-Reply-To: <136125.rc698079882@nixpkgs.nixlore.dev>
References: <136125@nixpkgs.nixlore.dev> <136125.rc698079882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136125#discussion_r698552021
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/default.nix b/pkgs/applications/editors/kakoune/default.nix
> @@ -1,18 +1,18 @@
> [...]
> +    sha256 = "13kc68vkrzg89khir6ayyxgbnmz16dhippcnw09hhzxivf5ayzpy";
>    };
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ ncurses asciidoc docbook_xsl libxslt ];
> +  buildInputs = [ asciidoc docbook_xsl libxslt ];
>    makeFlags = [ "debug=no" ];
>  
>    postPatch = ''

Nice. Removed.

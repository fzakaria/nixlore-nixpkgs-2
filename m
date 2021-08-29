From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kakoune: 2020.09.01 -> 2021.08.28
Date: Sun, 29 Aug 2021 22:27:41 +0000
Message-ID: <136125.rc698079799@nixpkgs.nixlore.dev>
In-Reply-To: <136125.patch.56feed592e34@nixpkgs.nixlore.dev>
References: <136125@nixpkgs.nixlore.dev> <136125.patch.56feed592e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136125#discussion_r698079799
X-GitHub-Login: Mic92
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

It also looks like none of those are needed anymore:

```suggestion
```

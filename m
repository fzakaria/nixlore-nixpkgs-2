From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weaviate: init at 1.17.0
Date: Sat, 24 Dec 2022 21:19:05 +0000
Message-ID: <207462.rc1056874176@nixpkgs.nixlore.dev>
In-Reply-To: <207462.rc1056828391@nixpkgs.nixlore.dev>
References: <207462@nixpkgs.nixlore.dev> <207462.rc1056828391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207462#discussion_r1056874176
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/weaviate/default.nix b/pkgs/servers/search/weaviate/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postInstall = ''
> +    mv $out/bin/weaviate-server $out/bin/weaviate
> +  '';
> +
> +  meta = with lib; {
> +    description = "The ML-first vector search engine";
> +    longDescription = ''
> +      Due to upstream making configuration via --config-file argument deprecated, configuration via

As far as I remember, some quirks about specific softwares are documented in the Nixpkgs manual itself. Things like LAPACK, URxvt, Emacs, the Linux kernel, X.Org etc.

https://nixos.org/manual/nixpkgs/stable/#chap-packages

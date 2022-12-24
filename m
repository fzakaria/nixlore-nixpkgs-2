From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weaviate: init at 1.17.0
Date: Sat, 24 Dec 2022 14:23:39 +0000
Message-ID: <207462.rc1056828391@nixpkgs.nixlore.dev>
In-Reply-To: <207462.patch.60739eb82f03@nixpkgs.nixlore.dev>
References: <207462@nixpkgs.nixlore.dev> <207462.patch.60739eb82f03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207462#discussion_r1056828391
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

This is a long description, not a tutorial. (And even for a tutorial this is far from being useful.)

Worse, this is the first release of this into Nixpkgs. There is no such a thing as "past" from our perspective. Deprecation? Config file option? What is this?

Remove this entirely.

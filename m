From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Mon, 12 Sep 2022 09:04:59 +0000
Message-ID: <186112.rc968164988@nixpkgs.nixlore.dev>
In-Reply-To: <186112.rc967561281@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.rc967561281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r968164988
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/manticoresearch/default.nix b/pkgs/servers/search/manticoresearch/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    cmake
> +    flex
> +  ];
> +
> +  buildInputs = [
> +    (boost.override { enableStatic = true; })
> +    mariadb.client
> +    mariadb-connector-c

Thanks, updated

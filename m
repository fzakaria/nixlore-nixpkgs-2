From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Fri, 21 Oct 2022 15:45:14 +0000
Message-ID: <186112.rc1001942625@nixpkgs.nixlore.dev>
In-Reply-To: <186112.rc1001722875@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.rc1001722875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r1001942625
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/manticoresearch/default.nix b/pkgs/servers/search/manticoresearch/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    "-DSTEMMER_INCLUDE_DIR=${stemmer}/include"
> +    "-DWITH_GALERA=0"
> +    "-DWITH_ICU_FORCE_STATIC=0"
> +    "-DWITH_RE2_FORCE_STATIC=0"
> +    "-DWITH_STEMMER_FORCE_STATIC=0"
> +  ];
> +
> +  meta = {

👍

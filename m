From: "andrewsmith" <andrewsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squawk: init at 0.20.0
Date: Thu, 09 Feb 2023 20:13:08 +0000
Message-ID: <214481.rc1101971126@nixpkgs.nixlore.dev>
In-Reply-To: <214481@nixpkgs.nixlore.dev>
References: <214481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214481#discussion_r1101971126
X-GitHub-Login: andrewsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpg_query/13.nix b/pkgs/development/libraries/libpg_query/13.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/pganalyze/libpg_query";
> +    description = "C library for accessing the PostgreSQL parser outside of the server environment";
> +    changelog = "https://github.com/pganalyze/libpg_query/raw/${version}/CHANGELOG.md";
> +    license = licenses.bsd3;
> +    platforms = platforms.unix;
> +    maintainers = [ maintainers.marsam ];

I'm happy to additionally be a maintainer for this, if that's desirable.

From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_partman: 4.4.1 -> 4.5.1
Date: Mon, 31 May 2021 10:35:54 +0000
Message-ID: <125007.rc642391955@nixpkgs.nixlore.dev>
In-Reply-To: <125007.rc642156609@nixpkgs.nixlore.dev>
References: <125007@nixpkgs.nixlore.dev> <125007.rc642156609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125007#discussion_r642391955
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_partman.nix b/pkgs/servers/sql/postgresql/ext/pg_partman.nix
> @@ -2,15 +2,15 @@
> [...]
> +  version = "4.5.1";
>  
>    buildInputs = [ postgresql ];
>  
>    src = fetchFromGitHub {
>      owner  = "pgpartman";
>      repo   = pname;
>      rev    = "refs/tags/v${version}";

Why? This not being my package I'd rather mess with it as little as possible...

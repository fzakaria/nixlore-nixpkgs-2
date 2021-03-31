From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_cron: 1.3.0 -> 1.3.1
Date: Wed, 31 Mar 2021 02:43:32 +0000
Message-ID: <118006.rc604555751@nixpkgs.nixlore.dev>
In-Reply-To: <118006.rc603864622@nixpkgs.nixlore.dev>
References: <118006@nixpkgs.nixlore.dev> <118006.rc603864622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118006#discussion_r604555751
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_cron.nix b/pkgs/servers/sql/postgresql/ext/pg_cron.nix
> @@ -2,15 +2,15 @@
> [...]
> +  version = "1.3.1";
>  
>    buildInputs = [ postgresql ];
>  
>    src = fetchFromGitHub {
>      owner  = "citusdata";
>      repo   = pname;
>      rev    = "refs/tags/v${version}";

updated, thanks!

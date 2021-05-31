From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_partman: 4.4.1 -> 4.5.1
Date: Mon, 31 May 2021 01:04:30 +0000
Message-ID: <125007.rc642156609@nixpkgs.nixlore.dev>
In-Reply-To: <125007.patch.29b5264841b5@nixpkgs.nixlore.dev>
References: <125007@nixpkgs.nixlore.dev> <125007.patch.29b5264841b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125007#discussion_r642156609
X-GitHub-Login: SuperSandro2000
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

```suggestion
    rev    = "v${version}";
```

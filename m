From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update default.nix
Date: Wed, 30 Aug 2023 20:23:48 +0000
Message-ID: <252422.rc1310780541@nixpkgs.nixlore.dev>
In-Reply-To: <252422.patch.2cde0501b986@nixpkgs.nixlore.dev>
References: <252422@nixpkgs.nixlore.dev> <252422.patch.2cde0501b986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252422#discussion_r1310780541
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlc/default.nix b/pkgs/development/tools/database/sqlc/default.nix
> @@ -8,7 +8,7 @@ buildGoModule {
>    inherit version;
>  
>    src = fetchFromGitHub {
> -    owner = "kyleconroy";
> +    owner = "sqlc-dev";

First, use the git command line. The web interface is too primitive and a bit unreliable.
Second, reword the commit message to this:

```
sqlc: update source repository

The repository changed to sqlc-dev on github. 
```

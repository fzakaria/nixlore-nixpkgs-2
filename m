From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.18.1 -> 1.18.2
Date: Fri, 20 Jan 2023 01:54:35 +0000
Message-ID: <211694.rc1082045125@nixpkgs.nixlore.dev>
In-Reply-To: <211694.patch.4c1873e25623@nixpkgs.nixlore.dev>
References: <211694@nixpkgs.nixlore.dev> <211694.patch.4c1873e25623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211694#discussion_r1082045125
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
> @@ -15,12 +15,12 @@
> [...]
> -  version = "1.18.1";
> +  version = "1.18.2";
>  
>    # not fetching directly from the git repo, because that lacks several vendor files for the web UI
>    src = fetchurl {
>      url = "https://dl.gitea.io/gitea/${version}/gitea-src-${version}.tar.gz";
> -    sha256 = "sha256-FUliQ77P0WiwB1dWHDY3FjeJdHhUAcs/97JKXBdEdl0=";
> +    sha256 = "sha256-NqlY5s3tZT9HO6X0knlTPwoY6tMsYm9SyH3CEZpIcy0=";

```suggestion
    hash = "sha256-NqlY5s3tZT9HO6X0knlTPwoY6tMsYm9SyH3CEZpIcy0=";
```

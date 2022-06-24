From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: disable parallel build
Date: Fri, 24 Jun 2022 13:31:38 +0000
Message-ID: <178864.rc906067489@nixpkgs.nixlore.dev>
In-Reply-To: <178864.patch.4a29a4e192f6@nixpkgs.nixlore.dev>
References: <178864@nixpkgs.nixlore.dev> <178864.patch.4a29a4e192f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178864#discussion_r906067489
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -2,7 +2,7 @@
>  , stdenv
>  , fetchurl
>  
> -# dependencies
> +  # dependencies

```suggestion
# dependencies
```

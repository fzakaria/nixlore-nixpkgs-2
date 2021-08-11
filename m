From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] digibyte: 7.17.2 -> 7.17.3
Date: Wed, 11 Aug 2021 13:41:58 +0000
Message-ID: <131007.rc686843319@nixpkgs.nixlore.dev>
In-Reply-To: <131007.r727501321@nixpkgs.nixlore.dev>
References: <131007@nixpkgs.nixlore.dev> <131007.r727501321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131007#discussion_r686843319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/digibyte.nix b/pkgs/applications/blockchains/digibyte.nix
> @@ -1,33 +1,21 @@
> [...]
>  with lib;
>  
>  stdenv.mkDerivation rec {
>    pname = "digibyte";
> -  version = "7.17.2";
> +  version = "7.17.3";
>  
>    name = pname + toString (optional (!withGui) "d") + "-" + version;

```suggestion
```

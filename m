From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/{text/typesetting}: replace name with pname&version
Date: Mon, 02 Aug 2021 14:37:20 +0000
Message-ID: <131709.rc681026506@nixpkgs.nixlore.dev>
In-Reply-To: <131709.patch.1a69d54885d2@nixpkgs.nixlore.dev>
References: <131709@nixpkgs.nixlore.dev> <131709.patch.1a69d54885d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131709#discussion_r681026506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/hevea/default.nix b/pkgs/tools/typesetting/hevea/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "hevea-2.35";
> +  pname = "hevea";
> +  version = "2.35";
>  
>    src = fetchurl {
> -    url = "http://pauillac.inria.fr/~maranget/hevea/distri/${name}.tar.gz";
> +    url = "http://pauillac.inria.fr/~maranget/hevea/distri/hevea-${version}.tar.gz";

```suggestion
    url = "https://pauillac.inria.fr/~maranget/hevea/distri/hevea-${version}.tar.gz";
```

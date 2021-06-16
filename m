From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:02:08 +0000
Message-ID: <127003.rc652833870@nixpkgs.nixlore.dev>
In-Reply-To: <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r652833870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agg/default.nix b/pkgs/development/libraries/agg/default.nix
> @@ -2,9 +2,10 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  name = "agg-2.5";
> +  pname = "agg";
> +  version = "2.5";
>    src = fetchurl {
> -    url = "http://www.antigrain.com/${name}.tar.gz";
> +    url = "http://www.antigrain.com/${pname}-${version}.tar.gz";

```suggestion
    url = "https://www.antigrain.com/${pname}-${version}.tar.gz";
```

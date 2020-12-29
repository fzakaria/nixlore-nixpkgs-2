From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vassal: 3.3.2 -> 3.14.12
Date: Tue, 29 Dec 2020 18:51:41 +0000
Message-ID: <107897.rc549811434@nixpkgs.nixlore.dev>
In-Reply-To: <107897.patch.63faa127df5b@nixpkgs.nixlore.dev>
References: <107897@nixpkgs.nixlore.dev> <107897.patch.63faa127df5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107897#discussion_r549811434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vassal/default.nix b/pkgs/games/vassal/default.nix
> @@ -1,19 +1,19 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "VASSAL-3.3.2";
> +  name = "VASSAL-3.4.12";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/vassalengine/${name}-linux.tar.bz2";
> -    sha256 = "1abhlkl27gyfa1lghvv76xa6ks5hiwv2s9wb9ddadm0m07f87n1w";
> +    url = "https://github.com/vassalengine/vassal/releases/download/3.4.12/VASSAL-3.4.12-linux.tar.bz2";

```suggestion
    url = "https://github.com/vassalengine/vassal/releases/download/${version}/VASSAL-${version}-linux.tar.bz2";
```

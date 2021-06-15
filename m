From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 15 Jun 2021 01:24:17 +0000
Message-ID: <126894.rc651380454@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r651380454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gmu/default.nix b/pkgs/applications/audio/gmu/default.nix
> @@ -5,10 +5,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "gmu-0.10.1";
> +  pname = "gmu";
> +  version = "0.10.1";
>  
>    src = fetchurl {
> -    url = "http://wejp.k.vu/files/${name}.tar.gz";
> +    url = "http://wejp.k.vu/files/${pname}-${version}.tar.gz";

```suggestion
    url = "https://wej.k.vu/files/${pname}-${version}.tar.gz";
```

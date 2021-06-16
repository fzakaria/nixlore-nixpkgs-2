From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:06:41 +0000
Message-ID: <126993.rc652837496@nixpkgs.nixlore.dev>
In-Reply-To: <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev> <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#discussion_r652837496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tokyo-cabinet/default.nix b/pkgs/development/libraries/tokyo-cabinet/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "tokyocabinet-1.4.48";
> +  pname = "tokyocabinet";
> +  version = "1.4.48";
>  
>    src = fetchurl {
> -    url = "http://fallabs.com/tokyocabinet/${name}.tar.gz";
> +    url = "http://fallabs.com/tokyocabinet/${pname}-${version}.tar.gz";

```suggestion
    url = "https://dbmx.net/tokyocabinet/${pname}-${version}.tar.gz";
```
Redirects to here.

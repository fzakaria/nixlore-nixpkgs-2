From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Tue, 22 Jun 2021 15:19:06 +0000
Message-ID: <127003.rc656326463@nixpkgs.nixlore.dev>
In-Reply-To: <127003.patch.bf884a789e87@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.patch.bf884a789e87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r656326463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openspecfun/default.nix b/pkgs/development/libraries/science/math/openspecfun/default.nix
> @@ -1,10 +1,13 @@
> [...]
>  
> -stdenv.mkDerivation {
> -  name = "openspecfun-0.5.3";
> -  src = fetchurl {
> -    url = "https://github.com/JuliaLang/openspecfun/archive/v0.5.3.tar.gz";
> -    sha256 = "1rs1bv8jq751fv9vq79890wqf9xlbjc7lvz3ighzyfczbyjcf18m";
> +stdenv.mkDerivation rec {
> +  name = "openspecfun";

```suggestion
  pname = "openspecfun";
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 29 Jun 2021 21:40:14 +0000
Message-ID: <126894.rc660982711@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r660982711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gtkperf/default.nix b/pkgs/development/tools/misc/gtkperf/default.nix
> @@ -1,9 +1,10 @@
> [...]
> -stdenv.mkDerivation {
> -  name = "gtkperf-0.40.0";
> +stdenv.mkDerivation rec {
> +  pname = "gtkperf";
> +  version = "0.40.0";
>    src = fetchurl {
> -    url = "mirror://sourceforge//gtkperf/gtkperf_0.40.tar.gz";
> +    url = "mirror://sourceforge//${pname}/${pname}_0.40.tar.gz";

```suggestion
    url = "mirror://sourceforge/${pname}/${pname}_0.40.tar.gz";
```

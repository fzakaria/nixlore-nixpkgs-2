From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcov: 1.14 -> 1.15
Date: Tue, 29 Dec 2020 04:03:30 +0000
Message-ID: <96495.rc549560115@nixpkgs.nixlore.dev>
In-Reply-To: <96495.patch.08b12f6385b3@nixpkgs.nixlore.dev>
References: <96495@nixpkgs.nixlore.dev> <96495.patch.08b12f6385b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96495#discussion_r549560115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/lcov/default.nix b/pkgs/development/tools/analysis/lcov/default.nix
> @@ -1,24 +1,16 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "lcov-1.14";
> -
> -  src = fetchurl {
> -    url = "mirror://sourceforge/ltp/${name}.tar.gz";
> -    sha256 = "06h7ixyznf6vz1qvksjgy5f3q2nw9akf6zx59npf0h3l32cmd68l";
> +  version = "v1.15";
> +  name = "lcov-${version}";

```suggestion
```

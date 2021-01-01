From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcov: 1.14 -> 1.15
Date: Fri, 01 Jan 2021 08:01:10 +0000
Message-ID: <96495.rc550743881@nixpkgs.nixlore.dev>
In-Reply-To: <96495.rc550727517@nixpkgs.nixlore.dev>
References: <96495@nixpkgs.nixlore.dev> <96495.rc550727517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96495#discussion_r550743881
X-GitHub-Login: knedlsepp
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

Let's rather set `version = "1.15";` and then `rev = "v${version}"`.

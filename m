From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Thu, 20 Apr 2023 05:42:33 +0000
Message-ID: <227145.rc1172104104@nixpkgs.nixlore.dev>
In-Reply-To: <227145.rc1171885750@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev> <227145.rc1171885750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#discussion_r1172104104
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -137,9 +138,8 @@ let
>      src = fetchFromGitHub {
>        owner = "google";
>        repo = "jax";
> -      # google/jax contains tags for jax and jaxlib. Only use jaxlib tags!
> -      rev = "refs/tags/${pname}-v${version}";
> -      hash = "sha256-DP68UwS9bg243iWU4MLHN0pwl8LaOcW3Sle1ZjsLOHo=";
> +      rev = "${pname}-v${version}";

Done

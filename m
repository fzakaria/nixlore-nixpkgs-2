From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Wed, 19 Apr 2023 21:47:16 +0000
Message-ID: <227145.rc1171885750@nixpkgs.nixlore.dev>
In-Reply-To: <227145.patch.fe108f01195a@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev> <227145.patch.fe108f01195a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#discussion_r1171885750
X-GitHub-Login: samuela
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

again please don't change rev

From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Tue, 27 Apr 2021 22:03:23 +0000
Message-ID: <120479.rc621636152@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc619639902@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc619639902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r621636152
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mapbox-earcut/default.nix b/pkgs/development/python-modules/mapbox-earcut/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "mapbox-earcut";
> +  version = "2.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "skogler";
> +    repo = "mapbox_earcut_python";
> +    rev = "257c2c82819acf72b2b757f200c160e55b9427fc";

ah alright! fixed.

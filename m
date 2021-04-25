From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sun, 25 Apr 2021 21:36:15 +0000
Message-ID: <120479.rc619882265@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc619639899@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc619639899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r619882265
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mapbox-earcut/default.nix b/pkgs/development/python-modules/mapbox-earcut/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, numpy
> +, pybind11
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mapbox-earcut";
> +  version = "2.2.2";

You're right. Something went wrong about this. `0.12.10` would be right. Will change that.

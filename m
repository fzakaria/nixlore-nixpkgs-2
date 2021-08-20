From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.gudhi: init + several dependencies
Date: Fri, 20 Aug 2021 19:44:20 +0000
Message-ID: <133539.rc693181105@nixpkgs.nixlore.dev>
In-Reply-To: <133539.rc692844848@nixpkgs.nixlore.dev>
References: <133539@nixpkgs.nixlore.dev> <133539.rc692844848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133539#discussion_r693181105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gudhi/default.nix b/pkgs/development/python-modules/gudhi/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    ${cmake}/bin/ctest --output-on-failure
> +  '';
> +
> +  pythonImportsCheck = [ "gudhi" "gudhi.hera" "gudhi.point_cloud" "gudhi.clustering" ];
> +
> +  meta = {
> +    description = "Library for Computational Topology and Topological Data Analysis (TDA)";
> +    homepage = "https://gudhi.inria.fr/python/3.4.1/";

This won't be updated automatically and will be stale in the future.

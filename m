From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.gudhi: init + several dependencies
Date: Fri, 20 Aug 2021 11:30:56 +0000
Message-ID: <133539.rc692874449@nixpkgs.nixlore.dev>
In-Reply-To: <133539.rc692844848@nixpkgs.nixlore.dev>
References: <133539@nixpkgs.nixlore.dev> <133539.rc692844848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133539#discussion_r692874449
X-GitHub-Login: yl3dy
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

Should the homepage option really point to the docs of the latest release? It might be misleading to users if the nix package would lag behind.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sphinxcontrib-mscgen: init at 0.6
Date: Fri, 23 Sep 2022 20:56:12 +0000
Message-ID: <192650.rc979058718@nixpkgs.nixlore.dev>
In-Reply-To: <192650.patch.19b2fafffef1@nixpkgs.nixlore.dev>
References: <192650@nixpkgs.nixlore.dev> <192650.patch.19b2fafffef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192650#discussion_r979058718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-mscgen/default.nix b/pkgs/development/python-modules/sphinxcontrib-mscgen/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pythonImportsCheck = [
> +    "sphinxcontrib.mscgen"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Sphinx extension using mscgen to render diagrams";
> +    homepage = "https://github.com/sphinx-contrib/mscgen";
> +    license = licenses.publicDomain;

missing maintainer

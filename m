From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sphinxcontrib-mscgen: init at 0.6
Date: Wed, 28 Sep 2022 13:16:04 +0000
Message-ID: <192650.rc982392874@nixpkgs.nixlore.dev>
In-Reply-To: <192650.patch.19b2fafffef1@nixpkgs.nixlore.dev>
References: <192650@nixpkgs.nixlore.dev> <192650.patch.19b2fafffef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192650#discussion_r982392874
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-mscgen/default.nix b/pkgs/development/python-modules/sphinxcontrib-mscgen/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pythonImportsCheck = [
> +    "sphinxcontrib.mscgen"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Sphinx extension using mscgen to render diagrams";
> +    homepage = "https://github.com/sphinx-contrib/mscgen";
> +    license = licenses.publicDomain;

Wondering if we should introduce `BOLA` as a license, so others don't have to look it up. Though the license says it's essentially in the public domain.

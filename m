From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pip: generate and install man pages
Date: Tue, 22 Aug 2023 15:15:31 +0000
Message-ID: <250398.rc1301807785@nixpkgs.nixlore.dev>
In-Reply-To: <250398.rc1301158587@nixpkgs.nixlore.dev>
References: <250398@nixpkgs.nixlore.dev> <250398.rc1301158587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250398#discussion_r1301807785
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-towncrier/default.nix b/pkgs/development/python-modules/sphinxcontrib-towncrier/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  propagatedBuildInputs = [ sphinx towncrier tomli ];
> +
> +  pythonImportsCheck = [ "sphinxcontrib.towncrier" ];
> +
> +  meta = with lib; {
> +    description = "Towncrier extension for Sphinx";
> +    homepage = "https://github.com/sphinx-contrib/sphinxcontrib-towncrier";
> +    maintainers = with maintainers; [ ];

Dropping. Looking around it's more maintained than unmaintained sphinxcontrib modules. I won't make it worse.

From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytm: init at 1.2.0
Date: Tue, 26 Oct 2021 05:44:00 +0000
Message-ID: <142609.rc736169836@nixpkgs.nixlore.dev>
In-Reply-To: <142609.rc736083823@nixpkgs.nixlore.dev>
References: <142609@nixpkgs.nixlore.dev> <142609.rc736083823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142609#discussion_r736169836
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytm/default.nix b/pkgs/development/python-modules/pytm/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, graphviz
> +, pandoc
> +, plantuml
> +}:
> +
> +let
> +  pydal' = pydal.overrideAttrs (old: rec {
> +    version = "20200714.1";

I was able to remove the pin just fine. You haven't specified the "pyproject" format so it's building happily as a "setuptools" package.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.karton-dashboard: Fix build
Date: Sun, 21 Aug 2022 01:54:07 +0000
Message-ID: <187574.rc950773606@nixpkgs.nixlore.dev>
In-Reply-To: <187574.patch.11213ea7f0dc@nixpkgs.nixlore.dev>
References: <187574@nixpkgs.nixlore.dev> <187574.patch.11213ea7f0dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187574#discussion_r950773606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/karton-dashboard/default.nix b/pkgs/development/python-modules/karton-dashboard/default.nix
> @@ -35,7 +35,8 @@ buildPythonPackage rec {
>      substituteInPlace requirements.txt \
>        --replace "Flask==2.0.3" "Flask" \
>        --replace "networkx==2.6.3" "networkx" \
> -      --replace "prometheus_client==0.11.0" "prometheus_client"
> +      --replace "prometheus_client==0.11.0" "prometheus_client" \
> +      --replace "mistune==0.8.4" "mistune"

mistune 0.8 to 2.0 is an update with breaking changes. Does the package still work?

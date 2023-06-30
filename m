From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.thorlabspm100: init at 1.2.2
Date: Fri, 30 Jun 2023 00:47:43 +0000
Message-ID: <240501.rc1247291915@nixpkgs.nixlore.dev>
In-Reply-To: <240501.patch.067aec55893b@nixpkgs.nixlore.dev>
References: <240501@nixpkgs.nixlore.dev> <240501.patch.067aec55893b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240501#discussion_r1247291915
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thorlabspm100/default.nix b/pkgs/development/python-modules/thorlabspm100/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  version = "1.2.2";
> +  pname = "thorlabspm100";
> +  format = "setuptools";
> +
> +  src = fetchPypi {

I noticed during the build that the source fetched from pypi does not contain tests.
The check phase seems to work when fetched from github. Would you please change this?

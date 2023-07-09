From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] vimPlugins.chadtree: add python dependencies
Date: Sun, 09 Jul 2023 21:38:52 +0000
Message-ID: <241834.rc1257545907@nixpkgs.nixlore.dev>
In-Reply-To: <241834.rc1257336459@nixpkgs.nixlore.dev>
References: <241834@nixpkgs.nixlore.dev> <241834.rc1257336459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241834#discussion_r1257545907
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynvim-pp/default.nix b/pkgs/development/python-modules/pynvim-pp/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "e9ac3171c7edcc0be020d63840d6af4222b69540";
> +    fetchSubmodules = false;
> +    hash = "sha256-H1sCwU2wl9HO92LNkvkCb1iLbZrTNMmYA/8qy9uCgyU=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pynvim
> +    setuptools

Yes, I tried without. Adding `setuptools` to `propagatedBuildInputs` seems to be common for `format = pyproject` packages.

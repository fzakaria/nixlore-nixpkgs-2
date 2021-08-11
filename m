From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.gudhi: init + several dependencies
Date: Wed, 11 Aug 2021 22:19:03 +0000
Message-ID: <133539.rc687233520@nixpkgs.nixlore.dev>
In-Reply-To: <133539.rc687217741@nixpkgs.nixlore.dev>
References: <133539@nixpkgs.nixlore.dev> <133539.rc687217741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133539#discussion_r687233520
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymanopt/default.nix b/pkgs/development/python-modules/pymanopt/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pymanopt";
> +  version = "0.2.5";
> +
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = "refs/tags/${version}";

Thanks a lot, will fix the packages!

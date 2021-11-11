From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flashtext: init at 2.7
Date: Thu, 11 Nov 2021 16:35:52 +0000
Message-ID: <142563.rc747651116@nixpkgs.nixlore.dev>
In-Reply-To: <142563.patch.0757207f3302@nixpkgs.nixlore.dev>
References: <142563@nixpkgs.nixlore.dev> <142563.patch.0757207f3302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142563#discussion_r747651116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flashtext/default.nix b/pkgs/development/python-modules/flashtext/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1kq5idfp9skqkjdcld40igxn2yqjly8jpmxawkp0skwxw29jpgm1";
> +  };
> +
> +  # json files that tests look for don't exist in the pypi dist
> +  doCheck = false;

@aanderse Please add a pythonImportsCheck. Also can we fetch from github to activate tests in addition to that?

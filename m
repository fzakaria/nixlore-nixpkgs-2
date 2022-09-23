From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 23 Sep 2022 16:13:30 +0000
Message-ID: <191532.rc978844407@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.ac7c5852e58f@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.ac7c5852e58f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r978844407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mf2py/default.nix b/pkgs/development/python-modules/mf2py/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, nose
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mf2py";
> +  version = "1.1.2";
> +
> +  # Pypi does not have the test files

That comment could be omitted everywhere because it does not really mater.

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-timeout: update patch URL
Date: Sat, 30 Jan 2021 15:46:30 +0000
Message-ID: <111268.rc567262989@nixpkgs.nixlore.dev>
In-Reply-To: <111268.rc567260914@nixpkgs.nixlore.dev>
References: <111268@nixpkgs.nixlore.dev> <111268.rc567260914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111268#discussion_r567262989
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-timeout/default.nix b/pkgs/development/python-modules/pytest-timeout/default.nix
> @@ -15,10 +15,9 @@ buildPythonPackage rec {
> [...]
> -    url = "https://bitbucket.org/pytest-dev/pytest-timeout/commits/36998c891573d8ec1db1acd4f9438cb3cf2aee2e/raw";
> -    sha256 = "05zc2w7mjgv8rm8i1cbxp7k09vlscmay5iy78jlzgjqkrx3wkf46";
> -  };
> +  patches = [
> +    ./36998c891573d8ec1db1acd4f9438cb3cf2aee2e.patch
> +  ];
>  
>    checkInputs = [ pytest pexpect ];

Let's not change anything except for the patch URL so this doesn't cause any rebuilds.

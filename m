From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.packageurl-python: init at 0.9.4
Date: Sun, 14 Mar 2021 19:11:06 +0000
Message-ID: <116325.rc593946608@nixpkgs.nixlore.dev>
In-Reply-To: <116325.rc593938939@nixpkgs.nixlore.dev>
References: <116325@nixpkgs.nixlore.dev> <116325.rc593938939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116325#discussion_r593946608
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/packageurl-python/default.nix b/pkgs/development/python-modules/packageurl-python/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "0.9.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0mpvj8imsaqhrgfq1cxx16flc5201y78kqa7bh2i5zxsc29843mx";
> +  };
> +
> +  pythonImportsCheck = [ "packageurl" ];

Sorry, this was more about the missing argument `pytestCheckHook`.
If you post the output, we can help figure out how to make the tests run.

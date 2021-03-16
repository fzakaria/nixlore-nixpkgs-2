From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.yapf: 0.30.0 -> 0.31.0
Date: Tue, 16 Mar 2021 22:34:32 +0000
Message-ID: <116523.rc595586483@nixpkgs.nixlore.dev>
In-Reply-To: <116523.patch.dfc5a87d5be1@nixpkgs.nixlore.dev>
References: <116523@nixpkgs.nixlore.dev> <116523.patch.dfc5a87d5be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116523#discussion_r595586483
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yapf/default.nix b/pkgs/development/python-modules/yapf/default.nix
> @@ -1,19 +1,56 @@
> [...]
>    pname = "yapf";
> -  version = "0.30.0";
> +  version = "0.31.0";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "3000abee4c28daebad55da6c85f3cd07b8062ce48e2e9943c8da1b9667d48427";
> +  src = fetchFromGitHub {

It seems like the tests are also included on PyPI.

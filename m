From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cupy: 8.6.0 -> 9.4.0
Date: Tue, 21 Sep 2021 05:04:38 +0000
Message-ID: <136873.rc712696820@nixpkgs.nixlore.dev>
In-Reply-To: <136873.patch.f9119539a549@nixpkgs.nixlore.dev>
References: <136873@nixpkgs.nixlore.dev> <136873.patch.f9119539a549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136873#discussion_r712696820
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
> @@ -7,12 +7,12 @@
> [...]
> -  version = "8.6.0";
> +  version = "9.4.0";
>    disabled = !isPy3k;
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "f3ed02ba18e38b4f3ed2c324fa08967e6714f59357ccb0b28badd9572e77500b";
> +    sha256 = "sha256:1mav8ddaj4y5vh9vaig9s6k4qwapssl8ic6si1l2zs2il0rvs0j4";

There is no need to add `sha256:` prefix.

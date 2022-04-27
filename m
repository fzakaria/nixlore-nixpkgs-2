From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python39Packages.nest-asyncio: 1.5.4 -> 1.5.5
Date: Wed, 27 Apr 2022 17:10:05 +0000
Message-ID: <170517.rc860047895@nixpkgs.nixlore.dev>
In-Reply-To: <170517.patch.45986a45c091@nixpkgs.nixlore.dev>
References: <170517@nixpkgs.nixlore.dev> <170517.patch.45986a45c091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170517#discussion_r860047895
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/augmax/default.nix b/pkgs/development/python-modules/augmax/default.nix
> @@ -1,16 +1,19 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "augmax";
>    version = "unstable-2022-02-19";
>    format = "setuptools";
>  
> +  disabled = pythonOlder "3.7";

why is this necessary? I don't think we have anything older than python3.7 packaged in nixpkgs?

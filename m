From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.autopep8: 1.7.1 -> 2.0.0
Date: Thu, 10 Nov 2022 19:31:19 +0000
Message-ID: <198486.rc1019536383@nixpkgs.nixlore.dev>
In-Reply-To: <198486.patch.de1d155444ab@nixpkgs.nixlore.dev>
References: <198486@nixpkgs.nixlore.dev> <198486.patch.de1d155444ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198486#discussion_r1019536383
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autopep8/default.nix b/pkgs/development/python-modules/autopep8/default.nix
> @@ -9,11 +9,11 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-8AWCIOTMDvYSGZb8jsHDLwc15Ea+I8Th9pLeC/IxdN0=";
> +    sha256 = "sha256-ixZZx/AD5pMZn1LK/9wGWFuwcWkAu8anRC/ZMdZYwHc=";
>    };
>  
>    propagatedBuildInputs = [ pycodestyle toml ];

`toml` dependency has been replaced by `tomli` upstream.

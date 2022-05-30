From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ua-parser: fix dependencies
Date: Mon, 30 May 2022 04:41:20 +0000
Message-ID: <175391.rc884413784@nixpkgs.nixlore.dev>
In-Reply-To: <175391.rc884386219@nixpkgs.nixlore.dev>
References: <175391@nixpkgs.nixlore.dev> <175391.rc884386219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175391#discussion_r884413784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ua-parser/default.nix b/pkgs/development/python-modules/ua-parser/default.nix
> @@ -9,7 +9,7 @@ buildPythonPackage rec {
>      sha256 = "0csh307zfz666kkk5idrw3crj1x8q8vsqgwqil0r1n1hs4p7ica7";
>    };
>  
> -  buildInputs = [ pyyaml ];
> +  propagatedBuildInputs = [ pyyaml ];

Yes, I know but I don't really know how to generate it and the code for it seems to be broken.

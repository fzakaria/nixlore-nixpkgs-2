From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.construct: Remove pytest-benchmark check dependency
Date: Wed, 01 Dec 2021 20:27:19 +0000
Message-ID: <126173.rc760545691@nixpkgs.nixlore.dev>
In-Reply-To: <126173.rc757685365@nixpkgs.nixlore.dev>
References: <126173@nixpkgs.nixlore.dev> <126173.rc757685365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126173#discussion_r760545691
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/construct/2.10.54.nix b/pkgs/development/python-modules/construct/2.10.54.nix
> @@ -14,7 +14,7 @@ buildPythonPackage rec {
>      sha256 = "1mqspsn6bf3ibvih1zna2glkg8iw7vy5zg9gzg0d1m8zcndk2c48";
>    };
>  
> -  checkInputs = [ pytestCheckHook pytest-benchmark enum34 numpy ];
> +  checkInputs = [ pytestCheckHook enum34 numpy ];

Actually, I just checked and 2.10.54 is only there for Python 2 support (search for `2.10.54` in `all-packages.nix`).

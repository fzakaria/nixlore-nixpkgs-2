From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.rasterio:_1.1.5_=E2=86=92_1.2.6?=
Date: Thu, 03 Jun 2021 15:26:48 +0000
Message-ID: <123589.rc644892025@nixpkgs.nixlore.dev>
In-Reply-To: <123589.patch.557878c70825@nixpkgs.nixlore.dev>
References: <123589@nixpkgs.nixlore.dev> <123589.patch.557878c70825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123589#discussion_r644892025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
> @@ -1,24 +1,25 @@
> [...]
>      repo = "rasterio";
>      rev = version;
> -    sha256 = "168b6hmx026jsvhnq6s5k0qfhzda02mmx1alax6wqk16mk63mqcz";
> +    sha256 = "sha256-0tq/0fba+/G9eWq2U1ERqCmEArTLDCiGn30DIJ8oC6g=";
>    };
>  
> -  checkInputs = [ boto3 pytest pytestcov packaging hypothesis ] ++ lib.optional (!isPy3k) mock;
> +  checkInputs = [ pytest pytestcov hypothesis shapely ];

this should be pytestCheckHook.

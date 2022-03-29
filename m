From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.rasterio:_1.2.6_=E2=86=92_1.2.1?= =?utf-8?q?0?=
Date: Tue, 29 Mar 2022 14:44:37 +0000
Message-ID: <166239.rc837565697@nixpkgs.nixlore.dev>
In-Reply-To: <166239.rc837529946@nixpkgs.nixlore.dev>
References: <166239@nixpkgs.nixlore.dev> <166239.rc837529946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166239#discussion_r837565697
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
> @@ -7,14 +7,14 @@
> [...]
>      owner = "mapbox";
>      repo = "rasterio";
>      rev = version;
> -    sha256 = "sha256-rf2qdUhbS4Z2+mvlN1RzZvlgTgjqiBoQzry4z5QLSUc=";
> +    sha256 = "sha256-xVGwQfQvxsqYihUYXENJAz9Qp9xBkhsGc/RheRTJxgo=";
>    };
>  
>    checkInputs = [ boto3 pytest pytest-cov packaging hypothesis shapely ] ++ lib.optional (!isPy3k) mock;

Updated.

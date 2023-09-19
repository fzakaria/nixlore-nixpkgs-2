From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 19 Sep 2023 07:19:48 +0000
Message-ID: <249464.rc1329679609@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305966868@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305966868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1329679609
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kikit/shapely/default.nix b/pkgs/development/python-modules/kikit/shapely/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    "test_info_handler"
> +  ];
> +
> +  pythonImportsCheck = [ "shapely" ];
> +
> +  meta = with lib; {
> +    description = "Geometric objects, predicates, and operations";
> +    homepage = "https://pypi.python.org/pypi/Shapely/";

Marking this resolved. We didn't write this code, but it seems to work, and we'd rather not touch this old code.

Please reopen if you have a suggestion for how to get our hands on an old version of shapely.

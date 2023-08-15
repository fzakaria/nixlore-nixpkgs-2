From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Sphinx: 5.3.0 -> 7.1.2
Date: Tue, 15 Aug 2023 10:54:53 +0000
Message-ID: <249230.rc1294449240@nixpkgs.nixlore.dev>
In-Reply-To: <249230.rc1294432808@nixpkgs.nixlore.dev>
References: <249230@nixpkgs.nixlore.dev> <249230.rc1294432808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249230#discussion_r1294449240
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
> @@ -30,29 +30,30 @@
> [...]
> +    repo = "sphinx";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-80bVg1rfBebgSOKbWkzP84vpm39iLgM8lWlVD64nSsQ=";
>      postFetch = ''
>        cd $out
>        mv tests/roots/test-images/testimäge.png \
> -        tests/roots/test-images/testimæge.png
> +         tests/roots/test-images/testimæge.png

Does anyone bother to align this way in Nixpkgs? I thought everything was always indented as 2 spaces with no regard for the tedium of alignment (tho I would prefer >2 spacing myself for readability)

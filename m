From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.reqif: python3 -> python
Date: Fri, 22 Jul 2022 14:24:23 +0000
Message-ID: <182264.rc927705188@nixpkgs.nixlore.dev>
In-Reply-To: <182264@nixpkgs.nixlore.dev>
References: <182264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182264#discussion_r927705188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textx/default.nix b/pkgs/development/python-modules/textx/default.nix
> @@ -53,7 +53,7 @@ let
>  
>      postInstall = ''
>        # FileNotFoundError: [Errno 2] No such file or directory: '$out/lib/python3.10/site-packages/textx/textx.tx
> -      cp "$src/textx/textx.tx" "$out/lib/${python.libPrefix}/site-packages/${pname}/"
> +      cp "$src/textx/textx.tx" "$out/${python.sitePackages}/${pname}/"

I changed that already on staging-next

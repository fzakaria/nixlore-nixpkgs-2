From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxdomain: 1.0.1 -> 1.0.2
Date: Sun, 25 Apr 2021 23:11:13 +0000
Message-ID: <120661.rc619894467@nixpkgs.nixlore.dev>
In-Reply-To: <120661.patch.17f00cd216e5@nixpkgs.nixlore.dev>
References: <120661@nixpkgs.nixlore.dev> <120661.patch.17f00cd216e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120661#discussion_r619894467
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nxdomain/default.nix b/pkgs/tools/networking/nxdomain/default.nix
> @@ -23,7 +23,7 @@ buildPythonApplication rec {
>      homepage = "https://github.com/zopieux/nxdomain";
>      description = "A domain (ad) block list creator";
>      platforms = platforms.all;
> -    license = licenses.gpl3Plus;
> +    license = licenses.gpl3Only;

[See spdx](https://github.com/Zopieux/nxdomain/blob/master/nxdomain/__init__.py#L1).

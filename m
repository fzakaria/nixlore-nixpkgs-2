From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.ffcv: fix build
Date: Mon, 25 Apr 2022 09:44:17 +0000
Message-ID: <170158.rc857445217@nixpkgs.nixlore.dev>
In-Reply-To: <170158.rc857228282@nixpkgs.nixlore.dev>
References: <170158@nixpkgs.nixlore.dev> <170158.rc857228282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170158#discussion_r857445217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffcv/default.nix b/pkgs/development/python-modules/ffcv/default.nix
> @@ -5,7 +5,7 @@
>  , numba
>  , opencv4
>  , pandas
> -, pkgconfig
> +, pkg-config

pkgconfig in pkgs is an alisa to pkg-config, the package which contains the pkg-config binary. In python3.pkgs/python3Packages it points to https://pypi.org/project/pkgconfig/ which is a python module wrapping pkg-config.

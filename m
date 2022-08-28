From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.napari-npe2: 0.5.1 -> 0.6.1
Date: Sun, 28 Aug 2022 12:30:45 +0000
Message-ID: <187585.rc956721117@nixpkgs.nixlore.dev>
In-Reply-To: <187585.rc956719529@nixpkgs.nixlore.dev>
References: <187585@nixpkgs.nixlore.dev> <187585.rc956719529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187585#discussion_r956721117
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/napari-npe2/default.nix b/pkgs/development/python-modules/napari-npe2/default.nix
> @@ -13,11 +13,14 @@
>  , rich
>  , setuptools-scm
>  , typer
> +, build
> +, rich

Duplicates break eval.

From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] black: 21.7b0 -> 21.8b0
Date: Mon, 06 Sep 2021 03:52:58 +0000
Message-ID: <136792.rc702545767@nixpkgs.nixlore.dev>
In-Reply-To: <136792.patch.05cb210e9fa6@nixpkgs.nixlore.dev>
References: <136792@nixpkgs.nixlore.dev> <136792.patch.05cb210e9fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136792#discussion_r702545767
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -10,6 +10,7 @@
>  , mypy-extensions
>  , pathspec
>  , parameterized
> +, platformdirs

Can the `appdirs` dependency be removed? https://github.com/psf/black/pull/2375

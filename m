From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utsushi: fix build with SANE 1.1 and above
Date: Thu, 22 Jun 2023 15:41:31 +0000
Message-ID: <237580.rc1238715307@nixpkgs.nixlore.dev>
In-Reply-To: <237580.rc1237338918@nixpkgs.nixlore.dev>
References: <237580@nixpkgs.nixlore.dev> <237580.rc1237338918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237580#discussion_r1238715307
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/utsushi/default.nix b/pkgs/misc/drivers/utsushi/default.nix
> @@ -37,6 +37,7 @@ in stdenv.mkDerivation rec {
>        url = "https://raw.githubusercontent.com/archlinux/svntogit-community/b3046e0e78b95440f135fcadb19a9eb531729a58/trunk/boost-1.74.patch";
>        sha256 = "sha256-W8R1l7ZPcsfiIy1QBJvh0M8du0w1cnTg3PyAz65v4rE=";
>      })
> +    ./sane_version.patch

Thanks - I've just noted that Gentoo have a patch so I've used that instead of committing my own.

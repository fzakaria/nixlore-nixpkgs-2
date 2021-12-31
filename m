From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dm-tree: refactor to build from sources
Date: Fri, 31 Dec 2021 19:37:38 +0000
Message-ID: <152971.rc777048930@nixpkgs.nixlore.dev>
In-Reply-To: <152971.patch.d507c399d1e8@nixpkgs.nixlore.dev>
References: <152971@nixpkgs.nixlore.dev> <152971.patch.d507c399d1e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152971#discussion_r777048930
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-tree/default.nix b/pkgs/development/python-modules/dm-tree/default.nix
> @@ -1,47 +1,56 @@
> [...]
> -    sha256 = "1f71dy5xa5ywa5chbdhpdf8k0w1v9cvpn3qyk8nnjm79j90la9c4";
> -    pname = "dm_tree";
> -    dist = "cp39";
> -    python = "cp39";
> -    abi = "cp39";
> -    platform = "manylinux_2_24_x86_64";
> +  # As of 2021-12-29, the latest stable version still builds with Bazel.
> +  version = "42e87fda83278e2eb32bb55225e1d1511e77c10c";

please use `unstable-YYYY-MM-DD` where the date is the date of the commit used

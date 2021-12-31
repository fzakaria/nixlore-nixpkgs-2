From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dm-tree: refactor to build from sources
Date: Fri, 31 Dec 2021 22:01:02 +0000
Message-ID: <152971.rc777059541@nixpkgs.nixlore.dev>
In-Reply-To: <152971.rc777049863@nixpkgs.nixlore.dev>
References: <152971@nixpkgs.nixlore.dev> <152971.rc777049863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152971#discussion_r777059541
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-tree/default.nix b/pkgs/development/python-modules/dm-tree/default.nix
> @@ -1,47 +1,56 @@
> [...]
> -, six
> -, stdenv
> +, abseil-cpp
> +, absl-py
> +, attrs
> +, numpy
> +, pybind11
> +, wrapt

Done.

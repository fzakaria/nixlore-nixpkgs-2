From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] python3Packages.ipython: 8.4.0 -> 8.8.0
Date: Wed, 01 Feb 2023 01:44:43 +0000
Message-ID: <212441.rc1092665750@nixpkgs.nixlore.dev>
In-Reply-To: <212441.patch.93d370164f63@nixpkgs.nixlore.dev>
References: <212441@nixpkgs.nixlore.dev> <212441.patch.93d370164f63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212441#discussion_r1092665750
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipython/default.nix b/pkgs/development/python-modules/ipython/default.nix
> @@ -21,33 +20,22 @@
>  , stack-data
>  , traitlets
>  
> -# Test dependencies
> +  # Test dependencies

Please remove the reindentation of the three comments.

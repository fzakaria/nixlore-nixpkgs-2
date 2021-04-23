From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gcsfs: init at 2021.04.0
Date: Fri, 23 Apr 2021 08:27:06 +0000
Message-ID: <120173.rc619037451@nixpkgs.nixlore.dev>
In-Reply-To: <120173.rc618969844@nixpkgs.nixlore.dev>
References: <120173@nixpkgs.nixlore.dev> <120173.rc618969844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120173#discussion_r619037451
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gcsfs/default.nix b/pkgs/development/python-modules/gcsfs/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  version = "2021.04.0";
> +
> +  # github sources needed for test data
> +  src = fetchFromGitHub {
> +    owner = "dask";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-qwLi4+rNSAneQbbq2ljf58jDluVo6b/2SUwUNpFb1/Y=";

IMO this package is professionally maintained. The hashing error was my mistake. Github shows the tag was created before I wrote my original commit.

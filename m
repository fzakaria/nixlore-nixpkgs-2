From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.importlib-metadata: 1.7.0 -> 3.4.0
Date: Fri, 19 Feb 2021 10:43:10 +0000
Message-ID: <113028.rc579091752@nixpkgs.nixlore.dev>
In-Reply-To: <113028.rc577602786@nixpkgs.nixlore.dev>
References: <113028@nixpkgs.nixlore.dev> <113028.rc577602786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113028#discussion_r579091752
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/importlib-metadata/default.nix b/pkgs/development/python-modules/importlib-metadata/default.nix
> @@ -8,22 +8,23 @@
> [...]
> +    sha256 = "sha256-+l2qRHenQUrjTpWULk3Qf2Kt9YkUPIdcEzweU8Tv840=";
>    };
>  
>    nativeBuildInputs = [ setuptools_scm ];
>  
> -  propagatedBuildInputs = [ zipp ]
> +  propagatedBuildInputs = [ toml zipp ]
>      ++ lib.optionals (!isPy3k) [ pathlib2 contextlib2 configparser ];

Removed, thanks.

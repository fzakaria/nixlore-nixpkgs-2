From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytest-datadir: 1.4.1 -> 1.5.0
Date: Sun, 05 Nov 2023 19:48:45 +0000
Message-ID: <259234.rc1382635718@nixpkgs.nixlore.dev>
In-Reply-To: <259234.patch.373b8ec642e0@nixpkgs.nixlore.dev>
References: <259234@nixpkgs.nixlore.dev> <259234.patch.373b8ec642e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259234#discussion_r1382635718
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-datadir/default.nix b/pkgs/development/python-modules/pytest-datadir/default.nix
> @@ -1,30 +1,37 @@
> [...]
> -    hash = "sha256-HyJ0rU1nHqRv8SHFS8m3GZ5409+JZIkoDgIVjy4ol54=";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-sRLqL+8Jf5Kz+qscuG3hClUuPA+33PQa+ob1ht/7CJE=";
>    };
>  
>    SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
>    nativeBuildInputs = [ setuptools-scm ];

Whenever setuptools_scm stops propagating setuptools, this will break.

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.terraformpy
Date: Wed, 01 Dec 2021 03:10:51 +0000
Message-ID: <148084.rc759821495@nixpkgs.nixlore.dev>
In-Reply-To: <148084@nixpkgs.nixlore.dev>
References: <148084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148084#discussion_r759821495
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mo_installer/default.nix b/pkgs/development/python-modules/mo_installer/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
> +  # contains no tests
> +  doCheck = false;

looks like they have tags https://github.com/s-ball/mo_installer/tags and test in their source, do you mind trying to build from the repo?

Also, the repo looks to have 0 activity in 3  years.

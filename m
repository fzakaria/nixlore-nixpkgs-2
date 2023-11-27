From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] setuptools-scm: add setup hook for version and sources inclusion
Date: Mon, 27 Nov 2023 13:36:40 +0000
Message-ID: <229460.rc1406168841@nixpkgs.nixlore.dev>
In-Reply-To: <229460.rc1401948823@nixpkgs.nixlore.dev>
References: <229460@nixpkgs.nixlore.dev> <229460.rc1401948823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229460#discussion_r1406168841
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-scm/setup-hook.sh b/pkgs/development/python-modules/setuptools-scm/setup-hook.sh
> @@ -0,0 +1,32 @@
> [...]
> +    fi
> +}
> +
> +# Include all tracked files.
> +# When a package uses setuptools-scm as a build-time dependency, it usually
> +# expects it to include all scm-tracked files in the built package, by default.
> +# This is the official setuptools-scm behavior, documented in
> +# https://github.com/pypa/setuptools_scm/#file-finders-hook-makes-most-of-manifestin-unnecessary

Thanks! fixed.

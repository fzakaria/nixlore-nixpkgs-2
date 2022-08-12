From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.future-stubs: init at 0.18.0.0
Date: Fri, 12 Aug 2022 22:35:28 +0000
Message-ID: <186135.rc944911907@nixpkgs.nixlore.dev>
In-Reply-To: <186135.patch.2a88a30a57fe@nixpkgs.nixlore.dev>
References: <186135@nixpkgs.nixlore.dev> <186135.patch.2a88a30a57fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186135#discussion_r944911907
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/future-stubs/001-fix-setup-files.patch b/pkgs/development/python-modules/future-stubs/001-fix-setup-files.patch
> @@ -0,0 +1,24 @@
> [...]
> +--- a/setup.py
> ++++ b/setup.py
> +@@ -41,7 +41,7 @@ setup(name=NAME,
> +       keywords=KEYWORDS,
> +       package_dir={'': 'src'},
> +       packages=PACKAGES,
> +-      install_requires=['python-future>=0.16.0'],
> ++      install_requires=['future>=0.16.0'],

Feel like this should probably be patched upstream as well.

From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.black: allow setuptools_scm-6.3.0
Date: Mon, 13 Sep 2021 15:22:16 +0000
Message-ID: <137617.rc707441236@nixpkgs.nixlore.dev>
In-Reply-To: <137617.patch.590c962ae1d8@nixpkgs.nixlore.dev>
References: <137617@nixpkgs.nixlore.dev> <137617.patch.590c962ae1d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137617#discussion_r707441236
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/newer-setuptools_scm.patch b/pkgs/development/python-modules/black/newer-setuptools_scm.patch
> @@ -0,0 +1,23 @@
> [...]
> +https://github.com/psf/black/commit/41e670064063e3e221b1c3c40db5aaae784b5231.patch
> +--- a/pyproject.toml
> ++++ b/pyproject.toml
> +@@ -23,10 +23,7 @@ extend-exclude = '''
> + # NOTE: You don't need this in your own Black configuration.
> + 
> + [build-system]
> +-# We're pinning setuptools-scm to bugfix versions only because for build-time

Can we remove the removal of the 3 commented lines from the patch?

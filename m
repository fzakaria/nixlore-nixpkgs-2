From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jaeger-client: init 4.6.1
Date: Thu, 21 Oct 2021 22:29:17 +0000
Message-ID: <139316.rc734088139@nixpkgs.nixlore.dev>
In-Reply-To: <139316.rc722670977@nixpkgs.nixlore.dev>
References: <139316@nixpkgs.nixlore.dev> <139316.rc722670977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139316#discussion_r734088139
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zest_releaser/default.nix b/pkgs/development/python-modules/zest_releaser/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, colorama
> +, fetchFromGitHub
> +, lib
> +, requests
> +, setuptools
> +, six
> +, twine
> +, test_setup

I'll remove `zest_releaser` (which requires this) and disable tests for `threadloop`. So this won't be a problem anymore.

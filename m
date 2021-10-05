From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jaeger-client: init 4.6.1
Date: Tue, 05 Oct 2021 20:40:47 +0000
Message-ID: <139316.rc722670977@nixpkgs.nixlore.dev>
In-Reply-To: <139316.r771959469@nixpkgs.nixlore.dev>
References: <139316@nixpkgs.nixlore.dev> <139316.r771959469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139316#discussion_r722670977
X-GitHub-Login: SuperSandro2000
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

How is this packaged used in zest_releaser? I can't find any usage in the repo but I did not dig very deep. I think our best option would be to try to remove it if it is easily possible as it seems to be very dead.

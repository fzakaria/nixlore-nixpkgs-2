From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ml-collections: init at 0.1.0
Date: Tue, 14 Sep 2021 09:19:37 +0000
Message-ID: <137768.rc708079980@nixpkgs.nixlore.dev>
In-Reply-To: <137768.patch.c944c6a3707c@nixpkgs.nixlore.dev>
References: <137768@nixpkgs.nixlore.dev> <137768.patch.c944c6a3707c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137768#discussion_r708079980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ml-collections/default.nix b/pkgs/development/python-modules/ml-collections/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +let
> +  requirements = fetchurl {
> +    url = "https://raw.githubusercontent.com/google/ml_collections/7f749a281c69f9d0b339c05ecb94b80d95029f25/requirements.txt";
> +    sha256 = "1xb351hiscj4zmajfkql3swpacdp6lmz8iwdvwwdx2zqw9a62zps";
> +  };
> +  requirements-test = fetchurl {
> +    url = "https://raw.githubusercontent.com/google/ml_collections/7f749a281c69f9d0b339c05ecb94b80d95029f25/requirements-test.txt";

Can this re-use version?

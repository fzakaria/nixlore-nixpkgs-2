From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.seasonal: init at 0.3.1
Date: Wed, 20 Sep 2023 19:25:18 +0000
Message-ID: <256348.rc1332081803@nixpkgs.nixlore.dev>
In-Reply-To: <256348.patch.5e6b138f309e@nixpkgs.nixlore.dev>
References: <256348@nixpkgs.nixlore.dev> <256348.patch.5e6b138f309e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256348#discussion_r1332081803
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seasonal/default.nix b/pkgs/development/python-modules/seasonal/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  version = "0.3.1";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "welch";
> +    repo = "seasonal";
> +    # There are no tags or releases, but this commit corresponds to the 0.3.1 version
> +    # PyPI project contains only a wheel

I truly believe that this is a better and safer way to go, as we are able to run tests

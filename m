From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 23 Sep 2022 12:37:29 +0000
Message-ID: <191532.rc978591348@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.b0f1f710ae3e@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.b0f1f710ae3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r978591348
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/microdata/default.nix b/pkgs/development/python-modules/microdata/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-BAygCLBLxZ033ZWRFSR52dSM2nPY8jXplDXQ8WW3KPo=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    html5lib
> +  ];
> +

Please run tests explicitly here.

> WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.

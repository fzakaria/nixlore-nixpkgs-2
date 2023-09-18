From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydateinfer: init at 0.3.0
Date: Mon, 18 Sep 2023 07:35:23 +0000
Message-ID: <255506.rc1328339584@nixpkgs.nixlore.dev>
In-Reply-To: <255506.rc1328218604@nixpkgs.nixlore.dev>
References: <255506@nixpkgs.nixlore.dev> <255506.rc1328218604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255506#discussion_r1328339584
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydateinfer/default.nix b/pkgs/development/python-modules/pydateinfer/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = "dateinfer";
> +    rev = "0.3.0,"; # yes the comma is required, this is correct name of git tag
> +    hash = "sha256-0gy7wfT/uMTmpdIF2OPGVeUh+4yqJSI2Ebif0Lf/DLM=";
> +  };
> +
> +  patches = [
> +    ./fix_examples_path_in_tests.patch
> +  ];

fixed

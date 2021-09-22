From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Wed, 22 Sep 2021 10:52:55 +0000
Message-ID: <138080.rc713822771@nixpkgs.nixlore.dev>
In-Reply-To: <138080.rc713636648@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev> <138080.rc713636648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#discussion_r713822771
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/oildev.nix b/pkgs/development/misc/resholve/oildev.nix
> @@ -0,0 +1,121 @@
> [...]
> +      sha256 = "17hcgb7r7cy8r1pwbdh8di0nvykdswlqj73c85k6z8m0filj3hbh";
> +      fetchSubmodules = true;
> +    };
> +    # just for submodule IIRC
> +    nativeBuildInputs = [ git ];
> +  };
> +
> +  oildev = python27Packages.buildPythonPackage rec {

Fair :)

I've added a commit there https://github.com/abathur/nix-py-dev-oil/commit/681cae5922372da08436d1a54d9a6074d3bce9b5

I'll likewise rotate this in with the next changeset in the pipeline.

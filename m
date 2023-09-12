From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orchard: init at 0.11.0
Date: Tue, 12 Sep 2023 15:11:38 +0000
Message-ID: <254729.rc1323195541@nixpkgs.nixlore.dev>
In-Reply-To: <254729.patch.3e81c4e05d3f@nixpkgs.nixlore.dev>
References: <254729@nixpkgs.nixlore.dev> <254729.patch.3e81c4e05d3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254729#discussion_r1323195541
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/orchard/default.nix b/pkgs/applications/virtualization/orchard/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-DRaolnvHpijnC1LuQlJCG3xj7cU6YJsbCxYrB22E82U=";
> +  };
> +  vendorHash = "sha256-BrzS+QtpGUHcYNNmSI6FlBtcYwNFri7R6nlVvFihdb4=";
> +
> +  nativeCheckInputs = [ tart ];
> +  # This has a ton of failures I cannot explain.
> +  doCheck = false;

Is it possible to disable the failing tests individually, so it's easier and more obvious to address them later on?

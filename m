From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogram: init at 1.8.3
Date: Fri, 10 Mar 2023 10:34:28 +0000
Message-ID: <215728.rc1132210522@nixpkgs.nixlore.dev>
In-Reply-To: <215728.patch.50c361e06484@nixpkgs.nixlore.dev>
References: <215728@nixpkgs.nixlore.dev> <215728.patch.50c361e06484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215728#discussion_r1132210522
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geogram/default.nix b/pkgs/development/libraries/geogram/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    make doc-devkit-full
> +    '';
> +
> +  nativeCheckInputs = [
> +    python3Packages.robotframework
> +  ];
> +
> +  # There are test failures as of version 1.8.3

do you see a path to where we can enable them?

are they few enough that we could disable only the failing tests?
could we report them upstream, so they can fix them?
or are they caused by nix sandbox build?

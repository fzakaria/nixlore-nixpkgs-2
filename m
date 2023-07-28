From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.flet: init at 0.6.2
Date: Fri, 28 Jul 2023 14:58:41 +0000
Message-ID: <229482.rc1277668748@nixpkgs.nixlore.dev>
In-Reply-To: <229482.rc1277446693@nixpkgs.nixlore.dev>
References: <229482@nixpkgs.nixlore.dev> <229482.rc1277446693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229482#discussion_r1277668748
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flet-core/default.nix b/pkgs/development/python-modules/flet-core/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  nativeBuildInputs = with python3.pkgs; [
> +    poetry-core
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    typing-extensions
> +    repath
> +  ];

This also prevents people from using `packageOverrides`.
@AndersonTorres In the future please request a review from someone who knows Python packaging before merging.

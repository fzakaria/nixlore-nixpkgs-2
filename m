From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gluonts: init at 0.13.5
Date: Sat, 23 Sep 2023 10:53:04 +0000
Message-ID: <255682.rc1334965808@nixpkgs.nixlore.dev>
In-Reply-To: <255682.patch.1006dcd76a0a@nixpkgs.nixlore.dev>
References: <255682@nixpkgs.nixlore.dev> <255682.patch.1006dcd76a0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255682#discussion_r1334965808
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gluonts/default.nix b/pkgs/development/python-modules/gluonts/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    fsspec
> +    cpflows
> +    numba
> +    statsmodels
> +    plotly
> +    matplotlib
> +    holidays
> +  ];

Some of the requirement (https://github.com/awslabs/gluonts/blob/dev/setup.py#L122C1-L131C32) could go into `passthru.optional-dependencies`.

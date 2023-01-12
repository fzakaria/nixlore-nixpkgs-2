From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.siuba: init at 0.4.2
Date: Thu, 12 Jan 2023 01:27:09 +0000
Message-ID: <210154.rc1067617406@nixpkgs.nixlore.dev>
In-Reply-To: <210154.rc1067609737@nixpkgs.nixlore.dev>
References: <210154@nixpkgs.nixlore.dev> <210154.rc1067609737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210154#discussion_r1067617406
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/siuba/default.nix b/pkgs/development/python-modules/siuba/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    hypothesis
> +    pytestCheckHook
> +  ];
> +  doCheck = false;
> +  # requires running mysql and postgres instances; see docker-compose.yml

There's not an obvious way such as test names or file names indicating separate backends which could simply be skipped with a regex.  It could potentially be hacked somehow.

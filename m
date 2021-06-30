From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piston-cli: add python3Packages.more-itertools as dep
Date: Wed, 30 Jun 2021 23:10:18 +0000
Message-ID: <128727.rc661867289@nixpkgs.nixlore.dev>
In-Reply-To: <128727.patch.7046e687bc50@nixpkgs.nixlore.dev>
References: <128727@nixpkgs.nixlore.dev> <128727.patch.7046e687bc50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128727#discussion_r661867289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/piston-cli/default.nix b/pkgs/tools/misc/piston-cli/default.nix
> @@ -9,7 +9,7 @@ python3Packages.buildPythonApplication rec {
>      sha256 = "qvDGVJcaMXUajdUQWl4W1dost8k0PsS9XX/o8uQrtfY=";
>    };
>  
> -  propagatedBuildInputs = with python3Packages; [ rich prompt_toolkit requests pygments pyyaml ];
> +  propagatedBuildInputs = with python3Packages; [ rich prompt_toolkit requests pygments pyyaml more-itertools ];

Why is this needed suddenly? Is this a regression from a change?

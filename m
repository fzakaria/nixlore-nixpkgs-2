From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piston-cli: add python3Packages.more-itertools as dep
Date: Wed, 30 Jun 2021 23:56:00 +0000
Message-ID: <128727.rc661882582@nixpkgs.nixlore.dev>
In-Reply-To: <128727.rc661867289@nixpkgs.nixlore.dev>
References: <128727@nixpkgs.nixlore.dev> <128727.rc661867289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128727#discussion_r661882582
X-GitHub-Login: ethancedwards8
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

I believe it is, I just fails to build now. I'm not sure why. I'm not sure at what point the build starts to fail, as I just noticed it the other day.

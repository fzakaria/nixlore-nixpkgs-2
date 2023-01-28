From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-rapidjson: disable check of overridden rapidjson
Date: Sat, 28 Jan 2023 06:40:36 +0000
Message-ID: <213082.rc1089663779@nixpkgs.nixlore.dev>
In-Reply-To: <213082.patch.0b5c2008dedf@nixpkgs.nixlore.dev>
References: <213082@nixpkgs.nixlore.dev> <213082.patch.0b5c2008dedf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213082#discussion_r1089663779
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-rapidjson/default.nix b/pkgs/development/python-modules/python-rapidjson/default.nix
> @@ -25,6 +25,8 @@ let
>          hash = "sha256-BjSZEwfCXA/9V+kxQ/2JPWbc26jQn35CfN8+8NW24s4=";
>        })
>      ];
> +    # valgrind_unittest failed
> +    doCheck = false;

Can we disable valgrind only instead?

From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Wed, 22 Sep 2021 13:55:27 +0000
Message-ID: <138080.rc713968947@nixpkgs.nixlore.dev>
In-Reply-To: <138080.rc713919420@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev> <138080.rc713919420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#discussion_r713968947
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/test.nix b/pkgs/development/misc/resholve/test.nix
> @@ -0,0 +1,227 @@
> [...]
> +            "$SHUNIT_CMD_TPUT" = true;
> +          };
> +        };
> +      };
> +    };
> +  module1 = resholvePackage {
> +    pname = "testmod1";
> +    version = "unreleased";

These are just tests.

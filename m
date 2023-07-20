From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pydantic: 1.10.9 -> 2.0.3
Date: Thu, 20 Jul 2023 23:36:53 +0000
Message-ID: <244564.rc1270099459@nixpkgs.nixlore.dev>
In-Reply-To: <244564.patch.250768e7f76e@nixpkgs.nixlore.dev>
References: <244564@nixpkgs.nixlore.dev> <244564.patch.250768e7f76e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244564#discussion_r1270099459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
> @@ -1,138 +1,73 @@
> [...]
> -      python-dotenv
> -    ];
>      email = [
>        email-validator
>      ];
>    };
>  
> +  passthru.v1 = callPackage ./v1.nix {};

That looks odd, is this actually used? I think we should remove it.

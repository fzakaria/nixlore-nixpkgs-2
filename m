From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pydantic: 1.10.9 -> 2.0.3
Date: Fri, 21 Jul 2023 00:50:57 +0000
Message-ID: <244564.rc1270130479@nixpkgs.nixlore.dev>
In-Reply-To: <244564.rc1270099459@nixpkgs.nixlore.dev>
References: <244564@nixpkgs.nixlore.dev> <244564.rc1270099459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244564#discussion_r1270130479
X-GitHub-Login: blaggacao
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

That's an oversight, removed in https://github.com/NixOS/nixpkgs/compare/0734be7a465c129a4ff92b1179ca1c8dcbf027a9..27b5cc26162f07368235823ea6f37df7627fd945 :smirk:

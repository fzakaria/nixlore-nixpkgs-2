From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.poetry-core: 1.5.1 -> 1.6.1
Date: Wed, 16 Aug 2023 22:51:55 +0000
Message-ID: <244535.rc1296512652@nixpkgs.nixlore.dev>
In-Reply-To: <244535.rc1296509359@nixpkgs.nixlore.dev>
References: <244535@nixpkgs.nixlore.dev> <244535.rc1296509359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244535#discussion_r1296512652
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
> @@ -39,10 +39,6 @@ let
>            rev = version;
>            hash = "sha256-Gc22Y2T4uO39jiOqEUFeOfnVCbknuDjmzFPZgk2eY74=";
>          };
> -        patches = [ ];
> -        nativeCheckInputs = old.nativeCheckInputs ++ [
> -          self.tomli-w
> -        ];

Yes. This was only needed because poetry used a different version of poetry-core than what's in pythonPackages.

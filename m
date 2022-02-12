From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.awscrt: 0.13.2 -> 0.13.3
Date: Sat, 12 Feb 2022 14:20:22 +0000
Message-ID: <159431.rc805165924@nixpkgs.nixlore.dev>
In-Reply-To: <159431.patch.fce5692a0537@nixpkgs.nixlore.dev>
References: <159431@nixpkgs.nixlore.dev> <159431.patch.fce5692a0537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159431#discussion_r805165924
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awscrt/default.nix b/pkgs/development/python-modules/awscrt/default.nix
> @@ -1,30 +1,56 @@
> [...]
>    pname = "awscrt";
> -  version = "0.13.2";
> +  version = "0.13.3";
> +  format = "setuptools";
>  
> -  buildInputs = lib.optionals stdenv.isDarwin [ CoreFoundation Security ];
> +  disabled = pythonOlder "3.6";
> +

https://github.com/NixOS/nixpkgs/runs/5166605353
Trailing white space.

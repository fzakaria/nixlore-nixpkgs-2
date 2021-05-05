From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.datclasses-json: 0.5.2 -> 0.5.3
Date: Wed, 05 May 2021 20:16:43 +0000
Message-ID: <121821.rc626868689@nixpkgs.nixlore.dev>
In-Reply-To: <121821.rc626859405@nixpkgs.nixlore.dev>
References: <121821@nixpkgs.nixlore.dev> <121821.rc626859405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121821#discussion_r626868689
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataclasses-json/default.nix b/pkgs/development/python-modules/dataclasses-json/default.nix
> @@ -21,10 +24,19 @@ buildPythonPackage rec {
>      marshmallow-enum
>    ];
>  
> +  checkInputs = with python3Packages; [

Oh, thanks! I'll make this a draft until that gets merged in and I'll rebase off of your changes.

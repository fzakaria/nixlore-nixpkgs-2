From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyairvisual: 5.0.4 -> 5.0.5
Date: Thu, 07 Jan 2021 15:44:18 +0000
Message-ID: <108677.rc553409466@nixpkgs.nixlore.dev>
In-Reply-To: <108677.rc553361835@nixpkgs.nixlore.dev>
References: <108677@nixpkgs.nixlore.dev> <108677.rc553361835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108677#discussion_r553409466
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyairvisual/default.nix b/pkgs/development/python-modules/pyairvisual/default.nix
> @@ -43,13 +43,14 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> -  pytestFlagsArray = [
> -    "tests"
> -  ];
> +  pytestFlagsArray = [ "tests" ];

It's more that I forgot zu update it.

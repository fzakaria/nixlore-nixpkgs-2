From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyairvisual: 5.0.4 -> 5.0.5
Date: Thu, 07 Jan 2021 14:30:02 +0000
Message-ID: <108677.rc553361835@nixpkgs.nixlore.dev>
In-Reply-To: <108677.patch.718840435968@nixpkgs.nixlore.dev>
References: <108677@nixpkgs.nixlore.dev> <108677.patch.718840435968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108677#discussion_r553361835
X-GitHub-Login: mweinelt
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

Odd, doesn't pytestCheckHook pick up that directory by default?

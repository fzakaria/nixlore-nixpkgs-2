From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.datclasses-json: 0.5.2 -> 0.5.3
Date: Wed, 05 May 2021 20:00:39 +0000
Message-ID: <121821.rc626859405@nixpkgs.nixlore.dev>
In-Reply-To: <121821.patch.0d3722b0cec2@nixpkgs.nixlore.dev>
References: <121821@nixpkgs.nixlore.dev> <121821.patch.0d3722b0cec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121821#discussion_r626859405
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataclasses-json/default.nix b/pkgs/development/python-modules/dataclasses-json/default.nix
> @@ -21,10 +24,19 @@ buildPythonPackage rec {
>      marshmallow-enum
>    ];
>  
> +  checkInputs = with python3Packages; [

The tests would be enabled with https://github.com/NixOS/nixpkgs/pull/115114/commits/4053c81e2991c933b775c524ebb8f2dd9717d41e in #115114.

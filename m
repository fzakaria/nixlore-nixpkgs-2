From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Wed, 23 Jun 2021 22:54:30 +0000
Message-ID: <127863.rc657512342@nixpkgs.nixlore.dev>
In-Reply-To: <127863.rc657509315@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev> <127863.rc657509315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#discussion_r657512342
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/milc/default.nix b/pkgs/development/python-modules/milc/default.nix
> @@ -30,6 +39,9 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "milc" ];
>  
> +  # checks are failing
> +  doCheck = false;

@jonringer PR

https://github.com/NixOS/nixpkgs/pull/127976

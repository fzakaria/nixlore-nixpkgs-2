From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.envisage: 4.9.2 -> 5.0.0
Date: Sat, 27 Mar 2021 00:00:35 +0000
Message-ID: <117719.rc602637221@nixpkgs.nixlore.dev>
In-Reply-To: <117719.rc602519146@nixpkgs.nixlore.dev>
References: <117719@nixpkgs.nixlore.dev> <117719.rc602519146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117719#discussion_r602637221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apptools/default.nix b/pkgs/development/python-modules/apptools/default.nix
> @@ -17,7 +17,6 @@ buildPythonPackage rec {
>      configobj
>      six
>      traitsui
> -  ] ++ lib.optionals (pythonOlder "3.9") [

Patching here would be the clean solution. Maybe there is already an upstream pr we can fetch? If not I think adding a comment with an upstream issue would be ideal.

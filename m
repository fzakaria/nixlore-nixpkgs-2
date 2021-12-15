From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.blspy: 1.0.6 -> 1.0.8
Date: Wed, 15 Dec 2021 12:50:17 +0000
Message-ID: <150789.rc769595547@nixpkgs.nixlore.dev>
In-Reply-To: <150789.patch.8ef21f4b411c@nixpkgs.nixlore.dev>
References: <150789@nixpkgs.nixlore.dev> <150789.patch.8ef21f4b411c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150789#discussion_r769595547
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blspy/default.nix b/pkgs/development/python-modules/blspy/default.nix
> @@ -40,12 +40,12 @@ buildPythonPackage rec {
>          sha256 = "sha256-lGz7o6DQVAuEc7yTp8bYS2kwjzHwGaNjugDi1ruRJOA=";
>          fetchSubmodules = true;
>        };
> -    })
> -
> -    # avoid dynamic linking error at import time
> -    (fetchpatch {

todo remove `fetchpatch` from fn args

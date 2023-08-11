From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.datrie: add build dependencies and improve derivation
Date: Fri, 11 Aug 2023 06:26:23 +0000
Message-ID: <247306.rc1290940771@nixpkgs.nixlore.dev>
In-Reply-To: <247306.rc1285167833@nixpkgs.nixlore.dev>
References: <247306@nixpkgs.nixlore.dev> <247306.rc1285167833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247306#discussion_r1290940771
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datrie/default.nix b/pkgs/development/python-modules/datrie/default.nix
> @@ -17,17 +19,24 @@ buildPythonPackage rec {
>      hash = "sha256-UlsI9jjVz2EV32zNgY5aASmM0jCy2skcj/LmSZ0Ydl0=";
>    };
>  
> +  patches = [

> tjni is doing work on the python infrastructure itself and fixing packages 

Ok, i didn't know and i then understand @tjni  won't maintain all impacted packages ;)

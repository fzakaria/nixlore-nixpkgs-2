From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.datrie: add build dependencies and improve derivation
Date: Thu, 10 Aug 2023 04:28:03 +0000
Message-ID: <247306.rc1289533397@nixpkgs.nixlore.dev>
In-Reply-To: <247306.rc1285167833@nixpkgs.nixlore.dev>
References: <247306@nixpkgs.nixlore.dev> <247306.rc1285167833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247306#discussion_r1289533397
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datrie/default.nix b/pkgs/development/python-modules/datrie/default.nix
> @@ -17,17 +19,24 @@ buildPythonPackage rec {
>      hash = "sha256-UlsI9jjVz2EV32zNgY5aASmM0jCy2skcj/LmSZ0Ydl0=";
>    };
>  
> +  patches = [

I updated this PR to use `postPatch` instead of a patch. Kept the wheel change in for now.

From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.opensfm: refactor after upstreaming cmake patch
Date: Sat, 26 Mar 2022 14:37:26 +0000
Message-ID: <163584.rc835771747@nixpkgs.nixlore.dev>
In-Reply-To: <163584.rc835764931@nixpkgs.nixlore.dev>
References: <163584@nixpkgs.nixlore.dev> <163584.rc835764931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163584#discussion_r835771747
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -44,19 +44,15 @@ let
>  in
>  buildPythonPackage rec {
>    pname = "OpenSfM";
> -  version = "0.5.2";
> +  version = "0.5.2pre";

What is the unstable format?

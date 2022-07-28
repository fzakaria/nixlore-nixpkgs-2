From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdm: 1.14.0 -> 2.1.2
Date: Thu, 28 Jul 2022 14:52:03 +0000
Message-ID: <182981.rc932331821@nixpkgs.nixlore.dev>
In-Reply-To: <182981.rc930102272@nixpkgs.nixlore.dev>
References: <182981@nixpkgs.nixlore.dev> <182981.rc930102272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182981#discussion_r932331821
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/findpython/default.nix b/pkgs/development/python-modules/findpython/default.nix
> @@ -13,19 +13,16 @@
> [...]
>  
> -let
> +buildPythonPackage rec {
>    pname = "findpython";
> -  version = "0.1.6";
> -in
> -buildPythonPackage {
> -  inherit pname version;

seems like that issue resolved itself anyhow, since the findpython and pdm-pep517 updates have already found their way onto master

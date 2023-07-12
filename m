From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Wed, 12 Jul 2023 11:47:46 +0000
Message-ID: <243050.rc1261060242@nixpkgs.nixlore.dev>
In-Reply-To: <243050.rc1261042483@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.rc1261042483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1261060242
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libretranslate/default.nix b/pkgs/development/python-modules/libretranslate/default.nix
> @@ -83,6 +84,20 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "libretranslate" ];
>  
> +  passthru = {
> +    static-compressed = pkgs.runCommand "libretranslate-data-compressed" {

I don't think it matters when libretranslate itself takes seconds or sometimes tens of seconds to do it's thing. It easir to maintain less code

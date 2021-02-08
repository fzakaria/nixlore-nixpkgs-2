From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docutils: add licensing details
Date: Mon, 08 Feb 2021 12:15:59 +0000
Message-ID: <112009.rc572000624@nixpkgs.nixlore.dev>
In-Reply-To: <112009.rc570894433@nixpkgs.nixlore.dev>
References: <112009@nixpkgs.nixlore.dev> <112009.rc570894433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112009#discussion_r572000624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docutils/default.nix b/pkgs/development/python-modules/docutils/default.nix
> @@ -29,9 +29,10 @@ buildPythonPackage rec {
> [...]
>    '';
>  
> -  meta = {
> +  meta = with lib; {
>      description = "Python Documentation Utilities";
>      homepage = "http://docutils.sourceforge.net/";
> -    maintainers = with lib.maintainers; [ AndersonTorres ];
> +    license = with licenses; [ publicDomain bsd2 psfl gpl3Plus ];

I thought there was a typo.

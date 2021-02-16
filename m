From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 16 Feb 2021 00:42:47 +0000
Message-ID: <113244.rc576485525@nixpkgs.nixlore.dev>
In-Reply-To: <113244.r590817834@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.r590817834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r576485525
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/dispatch.nix b/pkgs/applications/version-management/sourcehut/dispatch.nix
> @@ -22,12 +22,11 @@ buildPythonPackage rec {
> [...]
> +    export SRHT_PATH=${srht}/${python.sitePackages}/srht
>    '';
>  
> -  dontUseSetuptoolsCheck = true;
> -
>    meta = with lib; {
> -    homepage = "https://dispatch.sr.ht/~sircmpwn/dispatch.sr.ht";
> +    homepage = https://dispatch.sr.ht/~sircmpwn/dispatch.sr.ht;

Please re-quote all URLs.

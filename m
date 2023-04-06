From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.buildDunePackage: Drop support for useDune2
Date: Thu, 06 Apr 2023 20:37:07 +0000
Message-ID: <225044.rc1160237903@nixpkgs.nixlore.dev>
In-Reply-To: <225044.r1375539003@nixpkgs.nixlore.dev>
References: <225044@nixpkgs.nixlore.dev> <225044.r1375539003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225044#discussion_r1160237903
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppxlib/default.nix b/pkgs/development/ocaml-modules/ppxlib/default.nix
> @@ -66,7 +66,7 @@ buildDunePackage rec {
>    pname = "ppxlib";
>    inherit version;
>  
> -  duneVersion = if param.useDune2 or true then "2" else "1";
> +  duneVersion = param.duneVersion;

useDune2 is absent of this file !!!! how it was un-noticed.

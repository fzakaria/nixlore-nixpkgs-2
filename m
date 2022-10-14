From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.re: 1.9.0 -> 1.10.4
Date: Fri, 14 Oct 2022 10:01:40 +0000
Message-ID: <195928.rc995582757@nixpkgs.nixlore.dev>
In-Reply-To: <195928.rc995456632@nixpkgs.nixlore.dev>
References: <195928@nixpkgs.nixlore.dev> <195928.rc995456632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195928#discussion_r995582757
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/re/default.nix b/pkgs/development/ocaml-modules/re/default.nix
> @@ -2,15 +2,13 @@
> [...]
>  buildDunePackage rec {
>    pname = "re";
> -  version = "1.9.0";
> +  version = "1.10.4";
>  
> -  minimumOCamlVersion = "4.02";
> -
> -  useDune2 = lib.versionAtLeast ocaml.version "4.08";

Okay, I'm surprised it built for me of this is wrong. But I can revert the `useDune2` change

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [21.05] Firefox 92
Date: Fri, 10 Sep 2021 01:48:55 +0000
Message-ID: <137180.rc705836729@nixpkgs.nixlore.dev>
In-Reply-To: <137180.rc705359332@nixpkgs.nixlore.dev>
References: <137180@nixpkgs.nixlore.dev> <137180.rc705359332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137180#discussion_r705836729
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nss/default.nix b/pkgs/development/libraries/nss/default.nix
> @@ -18,16 +27,16 @@ let
>    #       It will rebuild itself using the version of this package (NSS) and if
>    #       an update is required do the required changes to the expression.
>    #       Example: nix-shell ./maintainers/scripts/update.nix --argstr package cacert
> -  version = "3.64";
> -  underscoreVersion = builtins.replaceStrings ["."] ["_"] version;
> +  version = "3.70";

Made the relevant change in #137236.

From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [21.05] Firefox 92
Date: Thu, 09 Sep 2021 13:56:31 +0000
Message-ID: <137180.rc705359332@nixpkgs.nixlore.dev>
In-Reply-To: <137180.patch.4944ced62755@nixpkgs.nixlore.dev>
References: <137180@nixpkgs.nixlore.dev> <137180.patch.4944ced62755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137180#discussion_r705359332
X-GitHub-Login: ajs124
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

This should probably update nss_latest instead

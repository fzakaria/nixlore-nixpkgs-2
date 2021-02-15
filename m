From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Mon, 15 Feb 2021 23:18:53 +0000
Message-ID: <113230.rc576466203@nixpkgs.nixlore.dev>
In-Reply-To: <113230.rc576457304@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev> <113230.rc576457304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#discussion_r576466203
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.15.nix b/pkgs/development/compilers/go/1.15.nix
> @@ -12,7 +12,15 @@ let
>    inherit (lib) optionals optionalString;
>  
>    go_bootstrap = callPackage ./bootstrap.nix {
> -    inherit Security;
> +    version = "1.14.15"; # Using prior version

I can't find anything that says we can't use the same version. It does make adding support for new arches easier.

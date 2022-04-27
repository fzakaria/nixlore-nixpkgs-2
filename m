From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: 2022.01 -> 2022.04
Date: Wed, 27 Apr 2022 09:03:48 +0000
Message-ID: <170564.rc859559140@nixpkgs.nixlore.dev>
In-Reply-To: <170564.rc859557818@nixpkgs.nixlore.dev>
References: <170564@nixpkgs.nixlore.dev> <170564.rc859557818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170564#discussion_r859559140
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -71,6 +74,12 @@ let
>      ];
>      depsBuildBuild = [ buildPackages.stdenv.cc ];
>  
> +    buildInputs = [

Oh, or maybe not, I guess it depends if they're tools targeted at the build machine or the host machine... kind of ambiguous for these, but I think having them be host-targeted is actually correct, ignore my previous comment.

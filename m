From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comby: init at 1.5.1
Date: Sat, 22 May 2021 11:14:58 +0000
Message-ID: <123986.rc637390547@nixpkgs.nixlore.dev>
In-Reply-To: <123986.patch.6decbaa747c1@nixpkgs.nixlore.dev>
References: <123986@nixpkgs.nixlore.dev> <123986.patch.6decbaa747c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123986#discussion_r637390547
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -762,6 +762,8 @@ let
>  
>      mparser =  callPackage ../development/ocaml-modules/mparser { };
>  
> +    mparser-pcre =  callPackage ../development/ocaml-modules/mparser-pcre { };

Consider moving `mparser-pcre` to `../development/ocaml-modules/mparser/pcre.nix`. I've started to establish this convention for multiple ocaml packages which are built from the same source archive and share a common prefix.

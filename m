From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haxe: add 4.2.1 and update default version
Date: Sun, 21 Mar 2021 09:08:56 +0000
Message-ID: <116953.rc598246866@nixpkgs.nixlore.dev>
In-Reply-To: <116953.rc598156999@nixpkgs.nixlore.dev>
References: <116953@nixpkgs.nixlore.dev> <116953.rc598156999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116953#discussion_r598246866
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/haxe/default.nix b/pkgs/development/compilers/haxe/default.nix
> @@ -1,14 +1,38 @@
> [...]
> +      sedlex_2
> +      xml-light
> +      ptmap
> +      camlp5
> +      sha
> +      dune_2
> +      luv
> +    ] ++ (if lib.versionAtLeast version "4.2" then [

I can predict what will be: at some point you will be so unhappy with similar contributions by others that you fork out and freeze `nixpkgs` for personal use (probably undoing there most of own contributions), and no one will maintain the ruins in `master`.

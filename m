From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haxe: add 4.2.1 and update default version
Date: Sat, 20 Mar 2021 23:15:36 +0000
Message-ID: <116953.rc598176935@nixpkgs.nixlore.dev>
In-Reply-To: <116953.rc598156999@nixpkgs.nixlore.dev>
References: <116953@nixpkgs.nixlore.dev> <116953.rc598156999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116953#discussion_r598176935
X-GitHub-Login: sternenseemann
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

Sure, why not. I agree it's a bit ugly, but when extlib 1.7.9 comes out we'll be able to get rid of this.

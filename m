From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haxe: add 4.2.1 and update default version
Date: Sun, 21 Mar 2021 11:07:53 +0000
Message-ID: <116953.rc598261420@nixpkgs.nixlore.dev>
In-Reply-To: <116953.rc598156999@nixpkgs.nixlore.dev>
References: <116953@nixpkgs.nixlore.dev> <116953.rc598156999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116953#discussion_r598261420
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

Not sure what you getting at, I generally maintain my contributions and have no intention of maintaining a fork of nixpkgs because why would I?

My intention with this function is merely to reduce code duplication, so we don't need to make the same adjustment in 10 places in the future if for example something in `ocamlPackages` changes.

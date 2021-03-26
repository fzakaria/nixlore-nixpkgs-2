From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Fri, 26 Mar 2021 13:35:41 +0000
Message-ID: <116826.rc602298307@nixpkgs.nixlore.dev>
In-Reply-To: <116826.rc597544937@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev> <116826.rc597544937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r602298307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libexsid/default.nix b/pkgs/development/libraries/libexsid/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, pkg-config
> +, docSupport ? true
> +, doxygen
> +, libftdi1
> +}:
> +let
> +  inherit (lib) optional optionalString;
> +in

it makes it clear that the lib function is used and not some local variable which is by chance named optional.

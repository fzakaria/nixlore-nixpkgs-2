From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotspot: add rust demangling support (merge with next hotspot release)
Date: Mon, 16 Aug 2021 10:16:33 +0000
Message-ID: <133655.rc689410992@nixpkgs.nixlore.dev>
In-Reply-To: <133655.rc689394160@nixpkgs.nixlore.dev>
References: <133655@nixpkgs.nixlore.dev> <133655.rc689394160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133655#discussion_r689410992
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hotspot/default.nix b/pkgs/development/tools/analysis/hotspot/default.nix
> @@ -1,36 +1,42 @@
> [...]
> +, kddockwidgets
> +, rustc-demangle
>  }:
>  
>  mkDerivation rec {
>    pname = "hotspot";
> -  version = "1.3.0";
> +  version = "unstable-2021-08-13";

I don't know, some projects CI is just set up to post its unstable releases onto the Github releases page even without setting the prerelease flag. Arch Linux apparently still packages 1.3.0. Might be worth asking upstream.

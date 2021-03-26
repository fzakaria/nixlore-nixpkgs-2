From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradm: 3.1-202012071814 -> 3.1-202102241600
Date: Fri, 26 Mar 2021 23:59:32 +0000
Message-ID: <117722.rc602637017@nixpkgs.nixlore.dev>
In-Reply-To: <117722.patch.b85094e0e971@nixpkgs.nixlore.dev>
References: <117722@nixpkgs.nixlore.dev> <117722.patch.b85094e0e971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117722#discussion_r602637017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/gradm/default.nix b/pkgs/os-specific/linux/gradm/default.nix
> @@ -5,11 +5,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "gradm";
> -  version = "3.1-202012071814";
> +  version = "3.1-202102241600";
>  
>    src  = fetchurl {
>      url    = "http://grsecurity.net/stable/${pname}-${version}.tar.gz";

Can we throw this onto web.archive.org if that happens more often?

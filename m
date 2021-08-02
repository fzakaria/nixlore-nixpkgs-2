From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/networking: replace name with pname&version
Date: Mon, 02 Aug 2021 08:51:20 +0000
Message-ID: <132341.rc680791196@nixpkgs.nixlore.dev>
In-Reply-To: <132341.patch.b2e9932ed8f7@nixpkgs.nixlore.dev>
References: <132341@nixpkgs.nixlore.dev> <132341.patch.b2e9932ed8f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132341#discussion_r680791196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vde2/default.nix b/pkgs/tools/networking/vde2/default.nix
> @@ -1,10 +1,11 @@
> [...]
> -  name = "vde2-2.3.2";
> +  pname = "vde2";
> +  version = "2.3.2";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/vde/vde2/2.3.1/${name}.tar.gz";
> +    url = "mirror://sourceforge/vde/vde2/${version}/vde2-${version}.tar.gz";
>      sha256 = "14xga0ib6p1wrv3hkl4sa89yzjxv7f1vfqaxsch87j6scdm59pr2";

I think the hash might be incorrect here.

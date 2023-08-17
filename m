From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pv: 1.6.20 -> 1.7.24
Date: Thu, 17 Aug 2023 20:26:34 +0000
Message-ID: <249594.rc1297705402@nixpkgs.nixlore.dev>
In-Reply-To: <249594.patch.6e94d9399285@nixpkgs.nixlore.dev>
References: <249594@nixpkgs.nixlore.dev> <249594.patch.6e94d9399285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249594#discussion_r1297705402
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pv/default.nix b/pkgs/tools/misc/pv/default.nix
> @@ -6,11 +6,11 @@
> [...]
>    src = fetchurl {
> -    url = "https://www.ivarch.com/programs/sources/pv-${version}.tar.bz2";
> -    sha256 = "00y6zla8h653sn4axgqz7rr0x79vfwl62a7gn6lzn607zwg9acg8";
> +    url = "https://www.ivarch.com/programs/sources/pv-${version}.tar.gz";
> +    sha256 = "sha256-O/Q8WAnI1QBm6urqWhFfZQPFejjBUZdbcQqivuhXtl4=";
>    };
>  
>    patches = [

I'm not sure, but I think this patch is not needed anymore.

Looks like the issue has been fixed with these commits upstream:

* https://codeberg.org/a-j-wood/pv/commit/f13f5e70c1b84cd748cd9e12d55251d78449e1b6
* https://codeberg.org/a-j-wood/pv/commit/7448c7f320d25c43dfd3da8d126a26ec65c33d3e

From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radeontop: 2018-06-03 -> 1.3
Date: Tue, 29 Dec 2020 08:34:49 +0000
Message-ID: <107868.rc549616832@nixpkgs.nixlore.dev>
In-Reply-To: <107868.patch.a1ed40fa1812@nixpkgs.nixlore.dev>
References: <107868@nixpkgs.nixlore.dev> <107868.patch.a1ed40fa1812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107868#discussion_r549616832
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/radeontop/default.nix b/pkgs/os-specific/linux/radeontop/default.nix
> @@ -3,11 +3,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "radeontop";
> -  version = "2019-06-03";
> +  version = "1.3";

I'm not an expert on how Nix is handling the sorting. At first glance it looks like that users will likely still end-up with `20xx` as it comes after `1.x`.

If I'm wrong then I will take it take and blame the Fedora package maintainer in me.

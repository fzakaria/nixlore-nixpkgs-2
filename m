From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radeontop: 2018-06-03 -> 1.3
Date: Tue, 29 Dec 2020 12:10:58 +0000
Message-ID: <107868.rc549681423@nixpkgs.nixlore.dev>
In-Reply-To: <107868.rc549616832@nixpkgs.nixlore.dev>
References: <107868@nixpkgs.nixlore.dev> <107868.rc549616832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107868#discussion_r549681423
X-GitHub-Login: rycee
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

The sorting is important for people who use `nix-env -u`, that's the reason why I kept the date format even after radeontop started with named versions.

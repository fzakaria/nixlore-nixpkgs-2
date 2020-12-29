From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radeontop: 2018-06-03 -> 1.3
Date: Tue, 29 Dec 2020 08:43:50 +0000
Message-ID: <107868.rc549619577@nixpkgs.nixlore.dev>
In-Reply-To: <107868.rc549616832@nixpkgs.nixlore.dev>
References: <107868@nixpkgs.nixlore.dev> <107868.rc549616832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107868#discussion_r549619577
X-GitHub-Login: lovesegfault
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

That's incorrect, from Nix's POV packages with different versions are just different packages.

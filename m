From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radeontop: 2018-06-03 -> 1.3
Date: Tue, 29 Dec 2020 08:47:13 +0000
Message-ID: <107868.rc549620630@nixpkgs.nixlore.dev>
In-Reply-To: <107868.rc549616832@nixpkgs.nixlore.dev>
References: <107868@nixpkgs.nixlore.dev> <107868.rc549616832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107868#discussion_r549620630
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

To clarify, only one version of a package exists at a time in nixpkgs. If two versions need to exist, they're made into different packages and used accordingly (like `gcc`, `gcc7`, `gcc8`, etc)

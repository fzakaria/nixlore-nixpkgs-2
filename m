From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liburing: bump version and fix cross compilation
Date: Tue, 30 Jun 2020 05:35:17 +0000
Message-ID: <91079.rc447420398@nixpkgs.nixlore.dev>
In-Reply-To: <91079.patch.1b75348af662@nixpkgs.nixlore.dev>
References: <91079@nixpkgs.nixlore.dev> <91079.patch.1b75348af662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91079#discussion_r447420398
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liburing/default.nix b/pkgs/development/libraries/liburing/default.nix
> @@ -4,25 +4,28 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "liburing";
> -  version = "0.6pre600_${builtins.substring 0 8 src.rev}";
> +  version = "0.7pre700_${builtins.substring 0 8 src.rev}";

The number after the version appears to be the commit number, which in this case would be 654. On the other hand, I think it would be better to stick to the stable 0.6 release and just apply the ARM patch.

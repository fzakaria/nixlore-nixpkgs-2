From: "gfrascadorio" <gfrascadorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] idutils: fix by using latest gnulib
Date: Tue, 13 Jul 2021 16:40:28 +0000
Message-ID: <129904.rc668935659@nixpkgs.nixlore.dev>
In-Reply-To: <129904.rc667450684@nixpkgs.nixlore.dev>
References: <129904@nixpkgs.nixlore.dev> <129904.rc667450684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129904#discussion_r668935659
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gnulib/default.nix b/pkgs/development/tools/gnulib/default.nix
> @@ -2,12 +2,12 @@
>  
>  stdenv.mkDerivation {
>    pname = "gnulib";
> -  version = "20200223";
> +  version =  "20210702";

Fixed

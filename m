From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-gpib: init at 4.3.6
Date: Tue, 01 Aug 2023 03:51:09 +0000
Message-ID: <245677.rc1280081495@nixpkgs.nixlore.dev>
In-Reply-To: <245677.rc1279729708@nixpkgs.nixlore.dev>
References: <245677@nixpkgs.nixlore.dev> <245677.rc1279729708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245677#discussion_r1280081495
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/linux-gpib/linux-gpib-kernel/default.nix b/pkgs/applications/science/electronics/linux-gpib/linux-gpib-kernel/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "linux-gpib";
> +  version = "4.3.6";
> +
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/linux-gpib/files/linux-gpib%20for%203.x.x%20and%202.6.x%20kernels/${version}/${pname}-${version}.tar.gz";
> +    hash = "sha256-Gze4xrvkhEgn+J5Jhrycezjp2uhlD1v6aX0WGv4J2Jg=";
> +  };

Tried this but receive `error: infinite recursion encountered`.  Can you give more details how can I apply this?

From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smpeg2: 412 -> unstable-2017-10-18
Date: Mon, 30 Nov 2020 08:40:56 +0000
Message-ID: <105216.rc532425459@nixpkgs.nixlore.dev>
In-Reply-To: <105216.rc532272862@nixpkgs.nixlore.dev>
References: <105216@nixpkgs.nixlore.dev> <105216.rc532272862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105216#discussion_r532425459
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/smpeg2/default.nix b/pkgs/development/libraries/smpeg2/default.nix
> @@ -1,21 +1,28 @@
> [...]
> -    rev = version;
> -    sha256 = "1irf2d8f150j8cx8lbb0pz1rijap536crsz0mw871xrh6wd2fd96";
> +    rev = "413";
> +    sha256 = "193amdwgxkb1zp7pgr72fvrdhcg3ly72qpixfxxm85rzz8g2kr77";
>    };
>  
>    patches = [
> -    ./gcc6.patch

I am not sure what you mean by this as you are commenting on a deleted line and the file `gcc6.patch` has been renamed to `hufftable-uint_max.patch`. Are you suggesting to drop the patch completely?

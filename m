From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smpeg2: 412 -> unstable-2017-10-18
Date: Tue, 01 Dec 2020 17:59:36 +0000
Message-ID: <105216.rc533612668@nixpkgs.nixlore.dev>
In-Reply-To: <105216.rc532272862@nixpkgs.nixlore.dev>
References: <105216@nixpkgs.nixlore.dev> <105216.rc532272862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105216#discussion_r533612668
X-GitHub-Login: Mic92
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

Right. I did not spot the rename.

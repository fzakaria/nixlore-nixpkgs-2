From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrentRasterbar: 1.2.6 -> 2.0.1
Date: Sun, 20 Dec 2020 13:10:26 +0000
Message-ID: <107194.rc546375236@nixpkgs.nixlore.dev>
In-Reply-To: <107194.rc546374943@nixpkgs.nixlore.dev>
References: <107194@nixpkgs.nixlore.dev> <107194.rc546374943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107194#discussion_r546375236
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtorrent-rasterbar/2.0/default.nix b/pkgs/development/libraries/libtorrent-rasterbar/2.0/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    owner = "arvidn";
> +    repo = "libtorrent";
> +    rev = "v${version}";
> +    sha256 = "04ppw901babkfkis89pyb8kiyn39kb21k1s838xjq5ghbral1b1c";
> +    fetchSubmodules = true;
> +  };
> +
> +  enableParallelBuilding = true;

fixed, thanks

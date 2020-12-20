From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrentRasterbar: 1.2.6 -> 2.0.1
Date: Sun, 20 Dec 2020 13:07:36 +0000
Message-ID: <107194.rc546374943@nixpkgs.nixlore.dev>
In-Reply-To: <107194.patch.12198a5685c8@nixpkgs.nixlore.dev>
References: <107194@nixpkgs.nixlore.dev> <107194.patch.12198a5685c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107194#discussion_r546374943
X-GitHub-Login: SuperSandro2000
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

This is already set by cmake.

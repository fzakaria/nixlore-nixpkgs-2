From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] hip: init at 4.3.1
Date: Mon, 06 Sep 2021 16:39:44 +0000
Message-ID: <136445.rc703006837@nixpkgs.nixlore.dev>
In-Reply-To: <136445.patch.75125b85d0e7@nixpkgs.nixlore.dev>
References: <136445@nixpkgs.nixlore.dev> <136445.patch.75125b85d0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136445#discussion_r703006837
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hip/default.nix b/pkgs/development/compilers/hip/default.nix
> @@ -0,0 +1,173 @@
> [...]
> +
> +  # patches = [(fetchpatch {
> +  #   # See https://github.com/ROCm-Developer-Tools/HIP/pull/2005
> +  #   name = "hiprtc-fix-PR2005";
> +  #   url = "https://patch-diff.githubusercontent.com/raw/ROCm-Developer-Tools/HIP/pull/2005.patch";
> +  #   sha256 = "1w35s2xpxny4j5llpaz912g1br9735vdfdld1nhqdvrdax2vxlc7";
> +  # })];
> +

Let's delete that commented out `patches` definition.

From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: 2.83.5 -> 2.90.0
Date: Fri, 18 Sep 2020 13:19:22 +0000
Message-ID: <98215.rc490943304@nixpkgs.nixlore.dev>
In-Reply-To: <98215.patch.524755d323f8@nixpkgs.nixlore.dev>
References: <98215@nixpkgs.nixlore.dev> <98215.patch.524755d323f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98215#discussion_r490943304
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/embree/default.nix b/pkgs/development/libraries/embree/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = [ ispc pkgconfig cmake ];
> +  buildInputs = [ tbb glfw openimageio libjpeg libpng libX11 libpthreadstubs ];
> +
> +  meta = with stdenv.lib; {
> +    description = "High performance ray tracing kernels from Intel";
> +    homepage = "https://embree.github.io/";
> +    maintainers = with maintainers; [ hodapp gebner ];

@Hodapp87 I've added you as a maintainer because you're already the maintainer of `embree2`.  Feel free to remove your name if this is not what you want.

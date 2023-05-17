From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanjuuni: 0.3 -> 0.4
Date: Wed, 17 May 2023 14:55:35 +0000
Message-ID: <218516.rc1196652858@nixpkgs.nixlore.dev>
In-Reply-To: <218516.rc1195589666@nixpkgs.nixlore.dev>
References: <218516@nixpkgs.nixlore.dev> <218516.rc1195589666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218516#discussion_r1196652858
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/sanjuuni/default.nix b/pkgs/tools/graphics/sanjuuni/default.nix
> @@ -4,27 +4,27 @@
>  , pkg-config
>  , ffmpeg
>  , poco
> +, ocl-icd
> +, opencl-clhpp
> +  # Opts
> +, withOpenCL ? true

> That it fails to build is also a pretty good argument to remove this option as it isn't tested and requires extra complexity.

Are you sure it doesn't build? From a glance at CI, it looks like it successfully built.

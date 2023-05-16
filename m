From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanjuuni: 0.3 -> 0.4
Date: Tue, 16 May 2023 19:34:34 +0000
Message-ID: <218516.rc1195611067@nixpkgs.nixlore.dev>
In-Reply-To: <218516.rc1195589666@nixpkgs.nixlore.dev>
References: <218516@nixpkgs.nixlore.dev> <218516.rc1195589666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218516#discussion_r1195611067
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

I've seen other packages have options to disable it. OpenCL is not exactly a light dependency; it's also optional for operation of the program.

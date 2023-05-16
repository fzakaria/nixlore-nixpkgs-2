From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanjuuni: 0.3 -> 0.4
Date: Tue, 16 May 2023 21:36:15 +0000
Message-ID: <218516.rc1195710705@nixpkgs.nixlore.dev>
In-Reply-To: <218516.rc1195589666@nixpkgs.nixlore.dev>
References: <218516@nixpkgs.nixlore.dev> <218516.rc1195589666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218516#discussion_r1195710705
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

Marking as resolved, feel free to undo this if you have further discussion.

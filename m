From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Wed, 25 May 2022 21:39:08 +0000
Message-ID: <120479.rc882136916@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc882130737@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc882130737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r882136916
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim/default.nix b/pkgs/applications/video/manim/default.nix
> @@ -1,64 +1,123 @@
> [...]
> +    tqdm
> +    watchdog
>  
> -    cairo sox ffmpeg xdg-utils
> +    ffmpeg
> +
> +    (texlive.combine manim-tinytex)
>    ];

I took the liberty to format it a bit.

From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Fri, 01 Apr 2022 22:44:35 +0000
Message-ID: <120479.rc840958913@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc636040319@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc636040319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r840958913
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim-community/default.nix b/pkgs/applications/video/manim-community/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +    ffmpeg_4
> +    xdg-utils
> +
> +    (texlive.combine manim-tinytex)
> +  ];
> +
> +  # no tests included with PyPi package. TODO: use github repo as source and
> +  # include tests

should be obsolete now

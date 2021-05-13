From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Thu, 13 May 2021 14:42:20 +0000
Message-ID: <120479.rc631863331@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc621137426@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc621137426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r631863331
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim-community/default.nix b/pkgs/applications/video/manim-community/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    ffmpeg_3
> +    xdg-utils
> +    # TODO: figure out which packages are exactly required
> +    texlive.combined.scheme-basic
> +  ];
> +
> +  doCheck = false;
> +  checkInputs = [ pytestCheckHook ];

Please see comment in current version of the file.

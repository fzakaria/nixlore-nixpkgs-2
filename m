From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sat, 24 Apr 2021 10:19:08 +0000
Message-ID: <120479.rc619640240@nixpkgs.nixlore.dev>
In-Reply-To: <120479.r644019612@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.r644019612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r619640240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim-community/default.nix b/pkgs/applications/video/manim-community/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    tqdm
> +    cairo
> +    sox
> +    ffmpeg_3
> +    xdg-utils
> +    texlive.combined.scheme-basic   # not too happy about this.. but it is hard to
> +                                    # declare which tex-packages are exactly
> +                                    # needed... maybe TODO

```suggestion
    # TODO: figure out which packages are exactly required
    texlive.combined.scheme-basic
```

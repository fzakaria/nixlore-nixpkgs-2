From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olive-editor: 1.2 -> 2023-03-20
Date: Thu, 23 Mar 2023 12:41:52 +0000
Message-ID: <222710.rc1146130723@nixpkgs.nixlore.dev>
In-Reply-To: <222710.rc1146100938@nixpkgs.nixlore.dev>
References: <222710@nixpkgs.nixlore.dev> <222710.rc1146100938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222710#discussion_r1146130723
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/olive-editor/default.nix b/pkgs/applications/video/olive-editor/default.nix
> @@ -1,34 +1,68 @@
> [...]
> +  which,
> +  wrapQtAppsHook,
> +  frei0r,
> +  opencolorio,
> +  ffmpeg-full,
> +  CoreFoundation,
> +  cmake,
> +  openimageio2,

Yes, and `nix build` works.

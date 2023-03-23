From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olive-editor: 1.2 -> 2023-03-20
Date: Thu, 23 Mar 2023 12:19:50 +0000
Message-ID: <222710.rc1146100938@nixpkgs.nixlore.dev>
In-Reply-To: <222710.patch.b5519d6089ea@nixpkgs.nixlore.dev>
References: <222710@nixpkgs.nixlore.dev> <222710.patch.b5519d6089ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222710#discussion_r1146100938
X-GitHub-Login: raboof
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

`nix-review` is unhappy about this one:

```
error: Function called without required argument "openimageio2" at /home/aengelen/.cache/nixpkgs-review/pr-222710-1/nixpkgs/pkgs/applications/video/olive-editor/default.nix:13, did you mean "openimageio" or "openimageio_1"?
```
Though I'm not sure why, as `openimageio2` is in `pkgs/top-level/aliases.nix`

From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add libplacebo
Date: Fri, 17 Feb 2023 14:31:26 +0000
Message-ID: <197979.rc1109892779@nixpkgs.nixlore.dev>
In-Reply-To: <197979.patch.59d2de73ede2@nixpkgs.nixlore.dev>
References: <197979@nixpkgs.nixlore.dev> <197979.patch.59d2de73ede2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197979#discussion_r1109892779
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -52,6 +52,7 @@
>  , withIlbc ? withFullDeps
>  , withJack ? withFullDeps && !stdenv.isDarwin # Jack audio
>  , withLadspa ? withFullDeps # LADSPA audio filtering
> +, withLibplacebo ? withFullDeps # libplacebo video processing library

```suggestion
, withLibplacebo ? withFullDeps && !stdenv.isDarwin # libplacebo video processing library
```

```
Device creation failed: -12.
Failed to set value 'vulkan' for option 'init_hw_device': Cannot allocate memory
Error parsing global options: Cannot allocate memory
```

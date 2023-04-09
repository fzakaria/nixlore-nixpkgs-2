From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: add tensorflow dnn backend support
Date: Sun, 09 Apr 2023 17:18:13 +0000
Message-ID: <224730.rc1161316085@nixpkgs.nixlore.dev>
In-Reply-To: <224730.patch.43797d4b9697@nixpkgs.nixlore.dev>
References: <224730@nixpkgs.nixlore.dev> <224730.patch.43797d4b9697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224730#discussion_r1161316085
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -79,6 +79,7 @@
>  , withSsh ? withHeadlessDeps # SFTP protocol
>  , withSvg ? withFullDeps # SVG protocol
>  , withSvtav1 ? withFullDeps && !stdenv.isAarch64 # AV1 encoder/decoder (focused on speed and correctness)
> +, withTensorflow ? withFullDeps # Tensorflow dnn backend support

```suggestion
, withTensorflow ? false # Tensorflow dnn backend support
```

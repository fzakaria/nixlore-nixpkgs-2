From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_[staging]_ffmpeg:_ffmpeg=5F4_=E2=86=92_ffmpeg?= =?utf-8?q?=5F5?=
Date: Sun, 05 Mar 2023 22:44:07 +0000
Message-ID: <218309.rc1125748487@nixpkgs.nixlore.dev>
In-Reply-To: <218309@nixpkgs.nixlore.dev>
References: <218309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218309#discussion_r1125748487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
> @@ -30,8 +30,8 @@ with lib;
>        beam = super.beam_nox;
>        cairo = super.cairo.override { x11Support = false; };
>        dbus = super.dbus.override { x11Support = false; };
> -      ffmpeg_4 = super.ffmpeg_4.override { ffmpegVariant = "headless"; };
> -      ffmpeg_5 = super.ffmpeg_5.override { ffmpegVariant = "headless"; };
> +      ffmpeg_4 = super.ffmpeg_4-headless;

please revert https://github.com/NixOS/nixpkgs/commit/9e3e928ad45fa9df11280be4ff581c4c11992e21

From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[staging]_ffmpeg:_ffmpeg=5F5_=E2=86=92_ffmpeg?= =?utf-8?q?=5F6?=
Date: Tue, 26 Sep 2023 09:38:47 +0000
Message-ID: <251494.rc1336929553@nixpkgs.nixlore.dev>
In-Reply-To: <251494.patch.a87f6a0054ae@nixpkgs.nixlore.dev>
References: <251494@nixpkgs.nixlore.dev> <251494.patch.a87f6a0054ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251494#discussion_r1336929553
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/freerdp/default.nix b/pkgs/applications/networking/remote/freerdp/default.nix
> @@ -8,7 +8,7 @@
>  , alsa-lib
>  , faac
>  , faad2
> -, ffmpeg
> +, ffmpeg_5

```suggestion
, ffmpeg_5 # Depends on deprecated libav features
```

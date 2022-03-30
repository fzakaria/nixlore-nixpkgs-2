From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-ffmpeg: init at 4.4.1-4, use as default for jellyfin
Date: Wed, 30 Mar 2022 00:15:03 +0000
Message-ID: <151617.rc838006626@nixpkgs.nixlore.dev>
In-Reply-To: <151617.patch.e6e91ba24b43@nixpkgs.nixlore.dev>
References: <151617@nixpkgs.nixlore.dev> <151617.patch.e6e91ba24b43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151617#discussion_r838006626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
> @@ -0,0 +1,29 @@
> +{ ffmpeg, ffmpeg-full, fetchFromGitHub, lib }:
> +(ffmpeg-full.override { ffmpeg = ffmpeg; }).overrideAttrs (old: rec {

```suggestion
(ffmpeg-full.override { }).overrideAttrs (old: rec {
```
ffmpeg_3 got removed.

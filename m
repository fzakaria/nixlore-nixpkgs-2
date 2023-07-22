From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin-ffmpeg: 5.1.2-8 -> 6.0-4, nv-codec-headers-12: init at 12.0.16.0
Date: Sat, 22 Jul 2023 21:33:44 +0000
Message-ID: <239467.rc1271346253@nixpkgs.nixlore.dev>
In-Reply-To: <239467.rc1271328370@nixpkgs.nixlore.dev>
References: <239467@nixpkgs.nixlore.dev> <239467.rc1271328370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239467#discussion_r1271346253
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
> @@ -1,21 +1,21 @@
> [...]
>  , fetchFromGitHub
>  , lib
>  }:
>  
> -(ffmpeg_5-full.override {
> -  nv-codec-headers = nv-codec-headers-11;
> +(ffmpeg_6-full.override {
> +  nv-codec-headers-11 = nv-codec-headers-12;

I see. Changing that would indeed be out of scope.

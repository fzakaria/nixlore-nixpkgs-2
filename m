From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.33 -> 0.3.34
Date: Tue, 31 Aug 2021 16:38:27 +0000
Message-ID: <135819.rc699497764@nixpkgs.nixlore.dev>
In-Reply-To: <135819.rc698670386@nixpkgs.nixlore.dev>
References: <135819@nixpkgs.nixlore.dev> <135819.rc698670386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135819#discussion_r699497764
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -27,28 +27,37 @@
>  , callPackage
>  , nixosTests
>  , withMediaSession ? true
> -, gstreamerSupport ? true, gst_all_1 ? null
> -, ffmpegSupport ? true, ffmpeg ? null
> -, bluezSupport ? true, bluez ? null, sbc ? null, libfreeaptx ? null, ldacbt ? null, fdk_aac ? null
> +, gstreamerSupport ? true
> +, gst_all_1 ? null

I'm fairly sure that is just a "that's just how it has always been done" case. At least for me it has, it was that way for existing optional deps so I used the same pattern for the ones I added.

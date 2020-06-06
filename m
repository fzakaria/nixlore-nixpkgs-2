From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: add rtc_use_pipewire
Date: Sat, 06 Jun 2020 09:07:29 +0000
Message-ID: <89565.rc436252809@nixpkgs.nixlore.dev>
In-Reply-To: <89565.patch.fae468b3ce1a@nixpkgs.nixlore.dev>
References: <89565@nixpkgs.nixlore.dev> <89565.patch.fae468b3ce1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89565#discussion_r436252809
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -17,6 +17,7 @@
>  , protobuf, speechd, libXdamage, cups
>  , ffmpeg, libxslt, libxml2, at-spi2-core
>  , jre
> +, pipewire_0_2

Haven't yet built this, but are you sure this is `pipewire_0_2` for all three channels?

I ran into some version incompatibility warnings when running pipewire 0.3 and google-chrome-stable (so I'd expect chrome to be built with `pipewire_0_2`, but `beta` and `dev` might use `pipewire`…

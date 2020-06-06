From: "jsravn" <jsravn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: add rtc_use_pipewire
Date: Sat, 06 Jun 2020 09:40:22 +0000
Message-ID: <89565.rc436254718@nixpkgs.nixlore.dev>
In-Reply-To: <89565.rc436252809@nixpkgs.nixlore.dev>
References: <89565@nixpkgs.nixlore.dev> <89565.rc436252809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89565#discussion_r436254718
X-GitHub-Login: jsravn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -17,6 +17,7 @@
>  , protobuf, speechd, libXdamage, cups
>  , ffmpeg, libxslt, libxml2, at-spi2-core
>  , jre
> +, pipewire_0_2

Yes I'm fairly certain it uses pipewire_0_2. Other distros which enable this all build against pipewire 0.2 and from the chromium source it doesn't look like they've updated for 0.3.

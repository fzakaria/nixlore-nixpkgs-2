From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-gtk: 0.40 -> 0.41, add darwin support
Date: Fri, 29 Jul 2022 16:17:00 +0000
Message-ID: <183716.rc933428479@nixpkgs.nixlore.dev>
In-Reply-To: <183716.rc933426636@nixpkgs.nixlore.dev>
References: <183716@nixpkgs.nixlore.dev> <183716.rc933426636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183716#discussion_r933428479
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spice-gtk/default.nix b/pkgs/development/libraries/spice-gtk/default.nix
> @@ -16,7 +17,7 @@
>  , libdrm
>  , libjpeg_turbo
>  , libopus
> -, libsoup
> +, libsoup_3

I see. I'll push another commit that reverts to libsoup.

From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: enable sixel support
Date: Wed, 25 Nov 2020 16:03:16 +0000
Message-ID: <104865.rc530483533@nixpkgs.nixlore.dev>
In-Reply-To: <104865.rc530217764@nixpkgs.nixlore.dev>
References: <104865@nixpkgs.nixlore.dev> <104865.rc530217764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104865#discussion_r530483533
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -45,6 +45,7 @@
>  , swiftSupport       ? false,          swift         ? null
>  , theoraSupport      ? true,           libtheora     ? null
>  , vaapiSupport       ? stdenv.isLinux, libva         ? null
> +, sixelSupport       ? true,           libsixel      ? null

> I would like to disable sixelSupport by default cause not every terminal supports and some like Kitty even do a better job themselves.

I tested Kitty 0.19.0 (with no user configuration) and mpv's sixel output didn't work with it ¯\\\_(ツ)\_/¯

From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: add pipewire gst plugins to GST_PLUGIN_PATH
Date: Mon, 08 Nov 2021 18:04:09 +0000
Message-ID: <145051.rc744970437@nixpkgs.nixlore.dev>
In-Reply-To: <145051.rc744767354@nixpkgs.nixlore.dev>
References: <145051@nixpkgs.nixlore.dev> <145051.rc744767354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145051#discussion_r744970437
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
> @@ -9,6 +9,9 @@
>  , copyDesktopItems
>  , fontconfig
>  , libpng
> +, pipewireSupport ? true

> Why would you want to disable this?

I suppose you wouldn't. Removed arg.

> Does this package build on darwin?
>
> Also why is there no meta.platforms set.

It *should*, however I don't have a machine to test on and the current derivation grabs the Linux binary in place of building it from source; it can be a future improvement. Added meta.platforms for x86_64 linux.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: add pipewire gst plugins to GST_PLUGIN_PATH
Date: Mon, 08 Nov 2021 14:19:34 +0000
Message-ID: <145051.rc744767354@nixpkgs.nixlore.dev>
In-Reply-To: <145051.patch.45db1b5f38d0@nixpkgs.nixlore.dev>
References: <145051@nixpkgs.nixlore.dev> <145051.patch.45db1b5f38d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145051#discussion_r744767354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
> @@ -9,6 +9,9 @@
>  , copyDesktopItems
>  , fontconfig
>  , libpng
> +, pipewireSupport ? true

Why would you want to disable this?

Does this package build on darwin?

Also why is there no meta.platforms set.

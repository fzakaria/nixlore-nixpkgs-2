From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] applications/networking: /s/name/pname&version/
Date: Mon, 05 Jul 2021 19:09:43 +0000
Message-ID: <129359.rc664095451@nixpkgs.nixlore.dev>
In-Reply-To: <129359.patch.ac79f89b704d@nixpkgs.nixlore.dev>
References: <129359@nixpkgs.nixlore.dev> <129359.patch.ac79f89b704d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129359#discussion_r664095451
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/skype4pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/skype4pidgin/default.nix
> @@ -2,10 +2,11 @@
>  , dbus-glib }:
>  
>  stdenv.mkDerivation rec {
> -  name = "skype4pidgin-novas0x2a-20120411-6c53f7c48f";
> +  name = "skype4pidgin-novas0x2a";

This package should just be dropped.
It hasn't worked for years, since the old skype for linux was retired.

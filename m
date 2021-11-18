From: "HollowMan6" <HollowMan6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.customize-ibus: init at 78
Date: Thu, 18 Nov 2021 16:48:10 +0000
Message-ID: <146353.rc752433761@nixpkgs.nixlore.dev>
In-Reply-To: <146353.rc752223672@nixpkgs.nixlore.dev>
References: <146353@nixpkgs.nixlore.dev> <146353.rc752223672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146353#discussion_r752433761
X-GitHub-Login: HollowMan6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/customize-ibus/default.nix b/pkgs/desktops/gnome/extensions/customize-ibus/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, stdenv, fetchFromGitHub, gnome, gettext, glib, ibus }:

> We do not need to do anything about the GNOME Shell dependencies as extensions run in Shell context.

OK, I see. 

> Though notify-send should probably be replaced by GNotification or even some more reasonable UI.

I will directly commit to the upstream and draft a new release for that case.

So close this PR now since I guess issues mentioned has been resolved.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-gtk: 0.40 -> 0.41, add darwin support
Date: Fri, 29 Jul 2022 16:15:29 +0000
Message-ID: <183716.rc933426636@nixpkgs.nixlore.dev>
In-Reply-To: <183716.patch.4acf603df206@nixpkgs.nixlore.dev>
References: <183716@nixpkgs.nixlore.dev> <183716.patch.4acf603df206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183716#discussion_r933426636
X-GitHub-Login: jtojnar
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

The libsoup 3 migration unfortunately is not that simple. It needs to be switched in all the reverse dependencies at the same time, see https://discourse.gnome.org/t/phodav-transition-notes/10483 and #182618

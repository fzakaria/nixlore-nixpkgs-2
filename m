From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Thu, 17 Feb 2022 12:30:07 +0000
Message-ID: <160343.rc808997403@nixpkgs.nixlore.dev>
In-Reply-To: <160343.rc808981130@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev> <160343.rc808981130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#discussion_r808997403
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgweather/default.nix b/pkgs/development/libraries/libgweather/default.nix
> @@ -22,13 +19,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libgweather";
> -  version = "40.0";
> +  version = "3.91.0";

I want to pull in patches where possible. E.g. https://gitlab.gnome.org/GNOME/evolution-data-server/-/merge_requests/90 looks reasonable.

Edit: opened https://gitlab.gnome.org/GNOME/evolution-data-server/-/merge_requests/93

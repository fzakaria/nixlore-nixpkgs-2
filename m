From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: unstable-2022-02-24 -> unstable-2022-08-01
Date: Thu, 11 Aug 2022 16:36:46 +0000
Message-ID: <184860.rc943690375@nixpkgs.nixlore.dev>
In-Reply-To: <184860.rc943687240@nixpkgs.nixlore.dev>
References: <184860@nixpkgs.nixlore.dev> <184860.rc943687240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184860#discussion_r943690375
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-gtk/default.nix b/pkgs/data/themes/catppuccin-gtk/default.nix
> @@ -6,22 +6,22 @@
>  , gtk-engine-murrine
>  , sassc
>  , which
> -, tweaks ? [ ]         # can be "nord" "black" "rimless". cannot mix "nord" and "black"
> +, tweaks ? [ ]         # can be "nord" "dracula" "black" "rimless" "normal". cannot mix "nord" and "dracula"

> They may be too cryptic to understand for newbies or other people who don't use Nix that heavily.

Though if they try to use it incorrectly, it will throw an error.

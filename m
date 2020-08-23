From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add optional libdbusmenu-glib support
Date: Sun, 23 Aug 2020 19:46:09 +0000
Message-ID: <96078.rc475257489@nixpkgs.nixlore.dev>
In-Reply-To: <96078.rc475202538@nixpkgs.nixlore.dev>
References: <96078@nixpkgs.nixlore.dev> <96078.rc475202538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96078#discussion_r475257489
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -8,6 +8,8 @@
>  , hunspellDicts, spellcheckerLanguage ? null # E.g. "de_DE"
>  # For a full list of available languages:
>  # $ cat pkgs/development/libraries/hunspell/dictionaries.nix | grep "dictFileName =" | awk '{ print $3 }'
> +# Add support for libdbusmenu-glib if needed
> +, libdbusmenu-glib, enableLibdbusmenuSupport ? false

Fixed the formatting and link to "libdbusmenu" instead.
 libdbusmenu is needed in DEs using a Mac-like appmenu. This is default in Unity and an optional feature for a range of DEs like Plasma, Xfce, Cinnamon and Budige.
I'm running Plasma on NixOS with appmenu enabled.

From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrap-gapps-hook: don't add data directories of icon dependencies into XDG_DATA_DIRS
Date: Thu, 17 Mar 2022 05:51:24 +0000
Message-ID: <163623.rc828775215@nixpkgs.nixlore.dev>
In-Reply-To: <163623.rc824271741@nixpkgs.nixlore.dev>
References: <163623@nixpkgs.nixlore.dev> <163623.rc824271741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163623#discussion_r828775215
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.section.md b/doc/languages-frameworks/gnome.section.md
> @@ -40,12 +40,6 @@ Unlike other libraries mentioned in this section, GdkPixbuf only supports a sing
>  
>  `gdk-pixbuf` contains [a setup hook](#ssec-gnome-hooks-gdk-pixbuf) that sets `GDK_PIXBUF_MODULE_FILE` from dependencies but as mentioned in further section, it is pretty limited. Loaders should propagate this setup hook.
>  
> -### Icons {#ssec-gnome-icons}

As far as I understand that, `relying on that` in the original text meant `relying on wrapper`, so having that text after the rare-case example preserves the meaning while moving it just after XDG_ICON_DIRS text makes it feel like relying on XDG_ICON_DIRS makes every user to download the theme :thinking:

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 5.30.0 -> 5.31.1
Date: Wed, 10 Nov 2021 22:40:46 +0000
Message-ID: <145427.rc747041847@nixpkgs.nixlore.dev>
In-Reply-To: <145427.patch.ea0fb50c6c5c@nixpkgs.nixlore.dev>
References: <145427@nixpkgs.nixlore.dev> <145427.patch.ea0fb50c6c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145427#discussion_r747041847
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -27,20 +27,21 @@
> [...]
>    };
>  
> -  # https://sources.debian.org/patches/calibre/5.30.0+dfsg-1
> +  # https://sources.debian.org/patches/calibre/5.31.1+dfsg-1
>    patches = [
>      #  allow for plugin update check, but no calibre version check
>      (fetchpatch {
>        name = "0001_only_plugin_update.patch";

I should suggest `kebab-case` as in the original filename.

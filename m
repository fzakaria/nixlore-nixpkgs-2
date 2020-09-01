From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin: register removal in release notes, aliases and module list
Date: Tue, 01 Sep 2020 14:43:06 +0000
Message-ID: <96879.rc481191184@nixpkgs.nixlore.dev>
In-Reply-To: <96879.rc480707116@nixpkgs.nixlore.dev>
References: <96879@nixpkgs.nixlore.dev> <96879.rc480707116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96879#discussion_r481191184
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -104,6 +104,7 @@ mapAliases ({
>    deadbeef-mpris2-plugin = deadbeefPlugins.mpris2; # added 2018-02-23
>    deadpixi-sam = deadpixi-sam-unstable;
>    debian_devscripts = debian-devscripts; # added 2016-03-23
> +  deepin = throw "deepin was a work in progress and it has been canceled and removed"; # added 2020-08-31

Done.

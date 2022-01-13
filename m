From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: switch to makeScopeWithSplicing
Date: Thu, 13 Jan 2022 02:37:22 +0000
Message-ID: <154751.rc783588558@nixpkgs.nixlore.dev>
In-Reply-To: <154751.patch.55460106baa0@nixpkgs.nixlore.dev>
References: <154751@nixpkgs.nixlore.dev> <154751.patch.55460106baa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154751#discussion_r783588558
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
> @@ -283,34 +291,34 @@ lib.makeScope pkgs.newScope (self: with self; {
>  } // lib.optionalAttrs (config.allowAliases or true) {
>  #### Legacy aliases
>  
> -  bijiben = gnome-notes; # added 2018-09-26

We should just drop these aliases. Opened https://github.com/NixOS/nixpkgs/pull/154834.

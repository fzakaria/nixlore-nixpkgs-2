From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Evolution with plugins
Date: Mon, 13 Jul 2020 14:06:20 +0000
Message-ID: <92775.rc453675376@nixpkgs.nixlore.dev>
In-Reply-To: <92775.rc453394843@nixpkgs.nixlore.dev>
References: <92775@nixpkgs.nixlore.dev> <92775.rc453394843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92775#discussion_r453675376
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
> @@ -156,8 +156,6 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    cheese = callPackage ./apps/cheese { };
>  
> -  evolution = callPackage ./apps/evolution { };

Weird, GitHub still has that https://github.com/dasj19/nixpkgs/blob/evolution-with-plugins/pkgs/desktops/gnome-3/apps/evolution/default.nix

From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Evolution with plugins
Date: Mon, 13 Jul 2020 13:26:29 +0000
Message-ID: <92775.rc453647600@nixpkgs.nixlore.dev>
In-Reply-To: <92775.rc453394843@nixpkgs.nixlore.dev>
References: <92775@nixpkgs.nixlore.dev> <92775.rc453394843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92775#discussion_r453647600
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
> @@ -156,8 +156,6 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    cheese = callPackage ./apps/cheese { };
>  
> -  evolution = callPackage ./apps/evolution { };

That file was moved to pkgs/applications/networking/mailreaders/evolution/evolution/default.nix .

It does not show on my system anymore.

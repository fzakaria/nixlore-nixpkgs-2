From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-network-displays: init at 0.90.4
Date: Sun, 20 Sep 2020 18:06:58 +0000
Message-ID: <96951.rc491717239@nixpkgs.nixlore.dev>
In-Reply-To: <96951.rc491716827@nixpkgs.nixlore.dev>
References: <96951@nixpkgs.nixlore.dev> <96951.rc491716827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96951#discussion_r491717239
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
> @@ -186,6 +186,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    gnome-nettool = callPackage ./apps/gnome-nettool { };
>  
> +  gnome-network-displays = callPackage ./apps/gnome-network-displays { };

:+1:.

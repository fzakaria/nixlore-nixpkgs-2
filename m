From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Sat, 15 Aug 2020 15:23:21 +0000
Message-ID: <95412.rc471000144@nixpkgs.nixlore.dev>
In-Reply-To: <95412.r467991711@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev> <95412.r467991711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#discussion_r471000144
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/appmenu-gtk-module/80-appmenu-gtk-module b/pkgs/applications/misc/appmenu-gtk-module/80-appmenu-gtk-module
> @@ -0,0 +1,12 @@
> +if [ -n "$GTK_MODULES" ]; then

This file looks like being accidentially committed, as you fetch it in https://github.com/NixOS/nixpkgs/pull/95412/files#diff-99ddb31a7124971ad49e040e6b3a3c5cR16.

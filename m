From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pantheon.evince: init
Date: Thu, 07 Oct 2021 06:23:20 +0000
Message-ID: <140828.rc723879257@nixpkgs.nixlore.dev>
In-Reply-To: <140828.patch.ac6f34a6698d@nixpkgs.nixlore.dev>
References: <140828@nixpkgs.nixlore.dev> <140828.patch.ac6f34a6698d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140828#discussion_r723879257
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/evince/default.nix b/pkgs/desktops/gnome/core/evince/default.nix
> @@ -40,6 +42,7 @@
>  , supportMultimedia ? true # PDF multimedia
>  , libgxps
>  , supportXPS ? true # Open XML Paper Specification via libgxps
> +, withPantheon ? false

Is there a reason to build it without?

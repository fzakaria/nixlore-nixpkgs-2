From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pantheon.evince: init
Date: Thu, 07 Oct 2021 08:36:18 +0000
Message-ID: <140828.rc723967879@nixpkgs.nixlore.dev>
In-Reply-To: <140828.rc723879257@nixpkgs.nixlore.dev>
References: <140828@nixpkgs.nixlore.dev> <140828.rc723879257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140828#discussion_r723967879
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/evince/default.nix b/pkgs/desktops/gnome/core/evince/default.nix
> @@ -40,6 +42,7 @@
>  , supportMultimedia ? true # PDF multimedia
>  , libgxps
>  , supportXPS ? true # Open XML Paper Specification via libgxps
> +, withPantheon ? false

that's for gnome. see next file

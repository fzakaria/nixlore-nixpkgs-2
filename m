From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Wed, 20 Oct 2021 07:41:31 +0000
Message-ID: <141264.rc732496086@nixpkgs.nixlore.dev>
In-Reply-To: <141264.rc731790591@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.rc731790591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r732496086
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/client-gnome.nix b/pkgs/applications/networking/instant-messengers/jami/client-gnome.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    cmake
> +    wrapQtAppsHook
> +    wrapGAppsHook
> +  ];
> +

It seems to me that the gnome client doesn't need qt wrapping at all. See the changes I made in the commits I pushed.

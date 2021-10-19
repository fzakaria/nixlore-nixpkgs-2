From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Tue, 19 Oct 2021 14:35:45 +0000
Message-ID: <141264.rc731936659@nixpkgs.nixlore.dev>
In-Reply-To: <141264.rc731790591@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.rc731790591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r731936659
X-GitHub-Login: linsui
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

It doesn't work. The gnome client can't start with this.

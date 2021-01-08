From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramboxpro: Migrate to using an AppImage
Date: Fri, 08 Jan 2021 17:58:06 +0000
Message-ID: <108787.rc554102809@nixpkgs.nixlore.dev>
In-Reply-To: <108787.patch.0bbfc96e61a9@nixpkgs.nixlore.dev>
References: <108787@nixpkgs.nixlore.dev> <108787.patch.0bbfc96e61a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108787#discussion_r554102809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/pro.nix b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
> @@ -1,42 +1,9 @@
> [...]
> -  pname = "rambox-pro";
> +  name = "ramboxpro";
>    version = "1.4.1";
>  
> -  dontBuild = true;
> -  dontStrip = true;
> -
> -  buildInputs = [ nss xorg.libXext xorg.libxkbfile xorg.libXScrnSaver ];

Why do we use the app image and not build it ourselves? 

Didn't read the PR description like normally.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x-create-mouse-void: init at 0.1
Date: Fri, 19 Aug 2022 07:16:38 +0000
Message-ID: <180641.rc949877909@nixpkgs.nixlore.dev>
In-Reply-To: <180641.patch.c3a4a7a9586b@nixpkgs.nixlore.dev>
References: <180641@nixpkgs.nixlore.dev> <180641.patch.c3a4a7a9586b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180641#discussion_r949877909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/x-create-mouse-void/default.nix b/pkgs/applications/window-managers/x-create-mouse-void/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/cas--/XCreateMouseVoid";
> +    description =
> +      "Creates an undecorated black window and prevents the mouse from entering that window";
> +    platforms = platforms.unix;
> +    license = ''

The package does not really have a license so we must set license.unfree.

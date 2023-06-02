From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [Backport release-23.05] Add packages
Date: Fri, 02 Jun 2023 20:24:45 +0000
Message-ID: <235645.rc1214803951@nixpkgs.nixlore.dev>
In-Reply-To: <235645.r1458432888@nixpkgs.nixlore.dev>
References: <235645@nixpkgs.nixlore.dev> <235645.r1458432888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235645#discussion_r1214803951
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/artwork/firewatch/default.nix b/pkgs/desktops/gnome/artwork/firewatch/default.nix
> @@ -0,0 +1,230 @@
> [...]
> +    EOF
> +        runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Lakeside Gnome dynamix wallpaper with more frames.";
> +    homepage = "https://github.com/manishprivet/dynamic-gnome-wallpapers";
> +    license = with licenses; [ mit ];

The repo claims MIT but there does not appear to be any license provided for the images themselves so it should probably be `unfree`.

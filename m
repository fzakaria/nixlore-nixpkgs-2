From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [Backport release-23.05] Add packages
Date: Fri, 02 Jun 2023 22:50:48 +0000
Message-ID: <235645.rc1214923906@nixpkgs.nixlore.dev>
In-Reply-To: <235645@nixpkgs.nixlore.dev>
References: <235645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235645#discussion_r1214923906
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/artwork/wallpaper-firewatch/default.nix b/pkgs/desktops/gnome/artwork/wallpaper-firewatch/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    substituteInPlace Firewatch-timed.xml \
> +      --replace /usr/share/backgrounds/gnome/Firewatch-timed/ $out/share/backgrounds/animated/Firewatch/
> +    substituteInPlace Firewatch.xml \
> +      --replace /usr/share/backgrounds/gnome/Firewatch-timed.xml $out/share/gnome-background-properties/Firewatch.xml
> +    '';
> +
> +  installPhase = ''
> +        runHook preInstall

This is misindented as well.

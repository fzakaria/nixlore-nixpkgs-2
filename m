From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Package the (Pop!_OS) COSMIC Desktop Environment
Date: Wed, 03 Nov 2021 12:50:52 +0000
Message-ID: <144411.rc741904243@nixpkgs.nixlore.dev>
In-Reply-To: <144411.patch.fe87d6180292@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev> <144411.patch.fe87d6180292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411#discussion_r741904243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/pop-desktop-widget/default.nix b/pkgs/desktops/gnome/core/pop-desktop-widget/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  installFlags = [ "prefix=" "DESTDIR=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "GTK desktop settings widget for Pop!_OS";
> +    maintainers = with maintainers; [ Enzime ];
> +    license = licenses.mit;
> +    homepage = src.meta.homepage;

Please put in the homepage as a string so that it can be easily copied.

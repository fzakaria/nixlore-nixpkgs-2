From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Package the (Pop!_OS) COSMIC Desktop Environment
Date: Wed, 03 Nov 2021 12:50:42 +0000
Message-ID: <144411.rc741904109@nixpkgs.nixlore.dev>
In-Reply-To: <144411.patch.64d24bd0791e@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev> <144411.patch.64d24bd0791e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411#discussion_r741904109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/cosmic-workspaces/default.nix b/pkgs/desktops/gnome/extensions/cosmic-workspaces/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  makeFlags = [ "XDG_DATA_HOME=$(out)/share" ];
> +
> +  meta = with lib; {
> +    description = "Vertically stacked workspaces (Pop!_OS fork)";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ Enzime ];
> +    homepage = src.meta.homepage;

Please put in the homepage as a string so that it can be easily copied.

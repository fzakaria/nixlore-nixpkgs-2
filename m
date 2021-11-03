From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Package the (Pop!_OS) COSMIC Desktop Environment
Date: Wed, 03 Nov 2021 12:50:48 +0000
Message-ID: <144411.rc741904178@nixpkgs.nixlore.dev>
In-Reply-To: <144411.patch.63d12765913a@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev> <144411.patch.63d12765913a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411#discussion_r741904178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/cosmic-dock/default.nix b/pkgs/desktops/gnome/extensions/cosmic-dock/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  makeFlags = [ "XDG_DATA_HOME=$(out)/share" ];
> +
> +  meta = with lib; {
> +    description = "Cosmic Dock (Pop!_OS fork of Ubuntu Dock)";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ Enzime ];
> +    homepage = src.meta.homepage;

Please put in the homepage as a string so that it can be easily copied.

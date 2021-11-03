From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Package the (Pop!_OS) COSMIC Desktop Environment
Date: Wed, 03 Nov 2021 12:50:28 +0000
Message-ID: <144411.rc741903910@nixpkgs.nixlore.dev>
In-Reply-To: <144411.patch.1d3e0785f793@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev> <144411.patch.1d3e0785f793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411#discussion_r741903910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pop-cosmic/default.nix b/pkgs/desktops/gnome/extensions/pop-cosmic/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  makeFlags = [ "XDG_DATA_HOME=$(out)/share" ];
> +
> +  meta = with lib; {
> +    description = "Computer Operating System Main Interface Components";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ Enzime ];
> +    homepage = src.meta.homepage;

Please put in the homepage as a string so that it can be easily copied.

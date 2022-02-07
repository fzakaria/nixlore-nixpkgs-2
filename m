From: "selene57" <selene57@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] levuaska-gtk-theme: init at 1.0
Date: Mon, 07 Feb 2022 03:06:03 +0000
Message-ID: <157654.rc800288654@nixpkgs.nixlore.dev>
In-Reply-To: <157654.rc800057263@nixpkgs.nixlore.dev>
References: <157654@nixpkgs.nixlore.dev> <157654.rc800057263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157654#discussion_r800288654
X-GitHub-Login: selene57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/levuaska-gtk-theme/default.nix b/pkgs/data/themes/levuaska-gtk-theme/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace Makefile.am --replace '$(DESTDIR)'/usr $out
> +  '';
> +
> +  preferLocalBuild = true;
> +
> +  meta = with lib; {
> +    description = "A flat material dark gtk theme by saimoomedits inspired by owl4ce's fleon theme.";

Thank you, amended my commit!

From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wofi-wifi-menu: init at 0.18
Date: Mon, 28 Aug 2023 03:37:51 +0000
Message-ID: <216668.rc1306874977@nixpkgs.nixlore.dev>
In-Reply-To: <216668.patch.80d130db46b7@nixpkgs.nixlore.dev>
References: <216668@nixpkgs.nixlore.dev> <216668.patch.80d130db46b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216668#discussion_r1306874977
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wofi-wifi-menu/default.nix b/pkgs/applications/misc/wofi-wifi-menu/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A fork of rofi-wifi-menu for wofi";
> +    homepage = "https://github.com/fourstepper/wofi-wifi-menu";
> +    maintainers = [ maintainers.calwe ];
> +    license = licenses.unfree;
> +    platforms = platforms.all;

Isn't wofi for wayland? And isn't wayland for Linux? Should this then be linux platforms?

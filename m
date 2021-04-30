From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofi-power-menu: init at 3.0.2
Date: Fri, 30 Apr 2021 02:04:17 +0000
Message-ID: <121028.rc623536451@nixpkgs.nixlore.dev>
In-Reply-To: <121028.patch.b50096409ee2@nixpkgs.nixlore.dev>
References: <121028@nixpkgs.nixlore.dev> <121028.patch.b50096409ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121028#discussion_r623536451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-power-menu/default.nix b/pkgs/applications/misc/rofi-power-menu/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    mkdir -p $out/bin
> +    cp rofi-power-menu $out/bin/rofi-power-menu
> +    cp dmenu-power-menu $out/bin/dmenu-power-menu
> +  '';
> +  meta = with lib; {
> +    description = "Shows a Power/Lock menu with Rofi";
> +    homepage = "https://github.com/${src.owner}/${src.repo}";
> +    maintainers = with maintainers; [ ];

A maintainer needs to be added.

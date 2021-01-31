From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armagetronad: 0.2.8.3.5 -> 0.2.9.1.0
Date: Sun, 31 Jan 2021 18:46:39 +0000
Message-ID: <111273.rc567467037@nixpkgs.nixlore.dev>
In-Reply-To: <111273.patch.f3e8b9c6bf37@nixpkgs.nixlore.dev>
References: <111273@nixpkgs.nixlore.dev> <111273.patch.f3e8b9c6bf37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111273#discussion_r567467037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/armagetronad/default.nix b/pkgs/games/armagetronad/default.nix
> @@ -1,30 +1,47 @@
> [...]
> +    ++ lib.optionals (!dedicatedServer) [ SDL SDL_image libxml2 libjpeg libpng libGLU libGL ];
>  
>    meta = with lib; {
>      homepage = "http://armagetronad.org";
> -    description = "An multiplayer networked arcade racing game in 3D similar to Tron";
> +    description = "A multiplayer networked arcade racing game in 3D similar to Tron";
> +    maintainers = with maintainers; [ numinit ];
>      license = licenses.gpl2;

gpl2Plus or gpl2Only?

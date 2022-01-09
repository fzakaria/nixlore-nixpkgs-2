From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 1.0.4
Date: Sun, 09 Jan 2022 06:54:47 +0000
Message-ID: <154051.rc780742188@nixpkgs.nixlore.dev>
In-Reply-To: <154051.rc780720089@nixpkgs.nixlore.dev>
References: <154051@nixpkgs.nixlore.dev> <154051.rc780720089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154051#discussion_r780742188
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/polymc/default.nix b/pkgs/games/polymc/default.nix
> @@ -23,34 +24,43 @@ in mkDerivation rec {
> [...]
> +    substituteInPlace CMakeLists.txt \
> +      --replace '17b47edd-c884-4997-926d-9e7f9a6b4647' '${msaClientID}'
>    '';
>  
> -  cmakeFlags = [ "-DMultiMC_LAYOUT=lin-system" ];
> +  cmakeFlags = [ "-DLauncher_LAYOUT=lin-system" ];
> +
> +  desktopItem = makeDesktopItem {

done

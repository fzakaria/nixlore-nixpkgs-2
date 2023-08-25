From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 535.98 -> 535.104.05
Date: Fri, 25 Aug 2023 19:22:20 +0000
Message-ID: <250932.rc1306069807@nixpkgs.nixlore.dev>
In-Reply-To: <250932.patch.d75758279f1a@nixpkgs.nixlore.dev>
References: <250932@nixpkgs.nixlore.dev> <250932.patch.d75758279f1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250932#discussion_r1306069807
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -27,10 +27,12 @@ rec {
> [...]
> -    openSha256 = "sha256-dgc5Z70NSpBARelNy6XaZ4e7Tz9vWJWeNek3TSztJus=";
> +    version = "535.104.05";
> +    settingsVersion = "535.98";
> +    persistencedVersion = "535.98";
> +    sha256_64bit = "sha256-L51gnR2ncL7udXY2Y1xG5+2CU63oh7h8elSC4z/L7ck=";
> +    sha256_aarch64 = "sha256-J4uEQQ5WK50rVTI2JysBBHLpmBEWQcQ0CihgEM6xuvk=";
> +    openSha256 = "sha256-0ng4hyiUt0rHZkNveFTo+dSaqkMFO4UPXh85/js9Zbw=";
>      settingsSha256 = "sha256-jCRfeB1w6/dA27gaz6t5/Qo7On0zbAPIi74LYLel34s=";

https://download.nvidia.com/XFree86/nvidia-settings/ - new version available in official release repository, might not be synced to GitHub yet

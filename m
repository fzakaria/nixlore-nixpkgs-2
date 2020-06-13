From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ArchiSteamFarm: 4.2.0.6 -> 4.2.2.1
Date: Sat, 13 Jun 2020 18:56:58 +0000
Message-ID: <90219.rc439760965@nixpkgs.nixlore.dev>
In-Reply-To: <90219.rc439760183@nixpkgs.nixlore.dev>
References: <90219@nixpkgs.nixlore.dev> <90219.rc439760183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90219#discussion_r439760965
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
> @@ -1,51 +1,41 @@
> [...]
>    meta = with stdenv.lib; {
>      description = "Application with primary purpose of idling Steam cards from multiple accounts simultaneously";
>      homepage = "https://github.com/JustArchiNET/ArchiSteamFarm";
>      license = licenses.asl20;
> -    platforms = [ "x86_64-linux" "armv7l-linux" "aarch64-linux" ];
> +    platforms = dotnetCorePackages.aspnetcore_3_1.meta.platforms;
>      maintainers = with maintainers; [ gnidorah ];
>      hydraPlatforms = [];

@veprbl Its still not build from sources, so I don't think we need load Hydra with that

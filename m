From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ArchiSteamFarm: 4.3.1.0 -> 5.1.5.3, use buildDotnetModule
Date: Sat, 13 Nov 2021 12:38:40 +0000
Message-ID: <145542.rc748719732@nixpkgs.nixlore.dev>
In-Reply-To: <145542.patch.5a633507c23e@nixpkgs.nixlore.dev>
References: <145542@nixpkgs.nixlore.dev> <145542.patch.5a633507c23e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145542#discussion_r748719732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
> @@ -1,42 +1,52 @@
> [...]
>      description = "Application with primary purpose of idling Steam cards from multiple accounts simultaneously";
>      homepage = "https://github.com/JustArchiNET/ArchiSteamFarm";
>      license = licenses.asl20;
> -    platforms = dotnetCorePackages.aspnetcore_3_1.meta.platforms;
> -    maintainers = with maintainers; [ ];
> -    hydraPlatforms = [];
> +    platforms = dotnetCorePackages.aspnetcore_5_0.meta.platforms;
> +    maintainers = with maintainers; [ SuperSandro2000 ];

I wouldn't mind if someone else would also be added here because I am not yet using ASF on NixOS.

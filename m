From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ArchiSteamFarm: 4.3.1.0 -> 5.1.5.3, use buildDotnetModule
Date: Sat, 13 Nov 2021 13:41:07 +0000
Message-ID: <145542.rc748725067@nixpkgs.nixlore.dev>
In-Reply-To: <145542.rc748719732@nixpkgs.nixlore.dev>
References: <145542@nixpkgs.nixlore.dev> <145542.rc748719732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145542#discussion_r748725067
X-GitHub-Login: legendofmiracles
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

I've added myself.

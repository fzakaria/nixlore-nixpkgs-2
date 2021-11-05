From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: 4.3.1.0 -> 5.1.5.3, use buildDotnetModule
Date: Fri, 05 Nov 2021 14:46:07 +0000
Message-ID: <144424.rc743724721@nixpkgs.nixlore.dev>
In-Reply-To: <144424.patch.c58d51d6f6be@nixpkgs.nixlore.dev>
References: <144424@nixpkgs.nixlore.dev> <144424.patch.c58d51d6f6be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144424#discussion_r743724721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
> @@ -1,42 +1,51 @@
> [...]
>  
>    meta = with lib; {
>      description = "Application with primary purpose of idling Steam cards from multiple accounts simultaneously";
>      homepage = "https://github.com/JustArchiNET/ArchiSteamFarm";
>      license = licenses.asl20;
> -    platforms = dotnetCorePackages.aspnetcore_3_1.meta.platforms;
> +    platforms = dotnetCorePackages.aspnetcore_5_0.meta.platforms;
>      maintainers = with maintainers; [ ];

Can you add me and optional yourself here?

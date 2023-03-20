From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baget: remove due to upstream being unmaintained
Date: Mon, 20 Mar 2023 00:19:47 +0000
Message-ID: <222006.rc1141510042@nixpkgs.nixlore.dev>
In-Reply-To: <222006.patch.4062f28a7638@nixpkgs.nixlore.dev>
References: <222006@nixpkgs.nixlore.dev> <222006.patch.4062f28a7638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222006#discussion_r1141510042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -65,7 +65,7 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [ArchiSteamFarm](https://github.com/JustArchiNET/ArchiSteamFarm), a C# application with primary purpose of idling Steam cards from multiple accounts simultaneously. Available as [services.archisteamfarm](#opt-services.archisteamfarm.enable).
>  
> -- [BaGet](https://loic-sharma.github.io/BaGet/), a lightweight NuGet and symbol server. Available at [services.baget](#opt-services.baget.enable).
> +- [BaGet](https://loic-sharma.github.io/BaGet/), a lightweight NuGet and symbol server. Available at services.baget.

Please revert this or does it fail to build now? Is that an issue with CI?

cc @pennae

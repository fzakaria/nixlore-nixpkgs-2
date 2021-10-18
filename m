From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: cleanup; point dotnet-sdk alias to 5.0; remove unsupported SDKs
Date: Mon, 18 Oct 2021 21:03:54 +0000
Message-ID: <139571.rc731314988@nixpkgs.nixlore.dev>
In-Reply-To: <139571.patch.eca667180beb@nixpkgs.nixlore.dev>
References: <139571@nixpkgs.nixlore.dev> <139571.patch.eca667180beb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139571#discussion_r731314988
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
> @@ -8,9 +8,6 @@ let
>      ffmpeg_4 alsa-lib SDL2 lttng-ust numactl
>    ];
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_5_0;

Don't we want to pin this? https://github.com/NixOS/nixpkgs/blob/0e1311038d7fba62f3ede044d6de60ae2653086f/doc/languages-frameworks/dotnet.section.md#dotnet-sdk-vs-dotnetcorepackagessdk-dotnet-sdk-vs-dotnetcorepackagessdk

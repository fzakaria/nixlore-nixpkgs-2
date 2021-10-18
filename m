From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: cleanup; point dotnet-sdk alias to 5.0; remove unsupported SDKs
Date: Mon, 18 Oct 2021 21:49:33 +0000
Message-ID: <139571.rc731340734@nixpkgs.nixlore.dev>
In-Reply-To: <139571.rc731314988@nixpkgs.nixlore.dev>
References: <139571@nixpkgs.nixlore.dev> <139571.rc731314988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139571#discussion_r731340734
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
> @@ -8,9 +8,6 @@ let
>      ffmpeg_4 alsa-lib SDL2 lttng-ust numactl
>    ];
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_5_0;

Addressed in eca667180beb2473ec85895a8679df7ffff9e7c8

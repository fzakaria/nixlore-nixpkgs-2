From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel: add missing dependencies and fix DAB demodulator
Date: Tue, 14 Mar 2023 22:15:23 +0000
Message-ID: <220746.rc1136279305@nixpkgs.nixlore.dev>
In-Reply-To: <220746.rc1136224291@nixpkgs.nixlore.dev>
References: <220746@nixpkgs.nixlore.dev> <220746.rc1136224291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220746#discussion_r1136279305
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
> @@ -75,24 +82,31 @@ mkDerivation rec {
> [...]
>      opencv3
>      qtcharts
> +    qtdeclarative
> +    qtgraphicaleffects
>      qtlocation
>      qtmultimedia
> +    qtquickcontrols
> +    qtquickcontrols2

Yeah, both of them are required: https://github.com/f4exb/sdrangel/wiki/Compile-from-source-in-Linux

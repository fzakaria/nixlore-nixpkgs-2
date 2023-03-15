From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel: add missing dependencies and fix DAB demodulator
Date: Wed, 15 Mar 2023 16:11:25 +0000
Message-ID: <220746.rc1137376518@nixpkgs.nixlore.dev>
In-Reply-To: <220746.rc1136224291@nixpkgs.nixlore.dev>
References: <220746@nixpkgs.nixlore.dev> <220746.rc1136224291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220746#discussion_r1137376518
X-GitHub-Login: SuperSandro2000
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

It builds without it, so I suspect that the doc is incorrect

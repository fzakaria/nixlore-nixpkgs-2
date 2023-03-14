From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel: add missing dependencies and fix DAB demodulator
Date: Tue, 14 Mar 2023 21:23:55 +0000
Message-ID: <220746.rc1136224291@nixpkgs.nixlore.dev>
In-Reply-To: <220746.patch.33c369df8f56@nixpkgs.nixlore.dev>
References: <220746@nixpkgs.nixlore.dev> <220746.patch.33c369df8f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220746#discussion_r1136224291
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

You are sure both?

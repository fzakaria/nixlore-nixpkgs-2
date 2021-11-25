From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Thu, 25 Nov 2021 11:29:29 +0000
Message-ID: <141883.rc756807008@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.f5b0eb3cf6de@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.f5b0eb3cf6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r756807008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qarma-for-qt6/default.qmake.nix b/pkgs/tools/misc/qarma-for-qt6/default.qmake.nix
> @@ -0,0 +1,139 @@
> [...]
> +  # TODO better. we do not want to set this for every libsForQt6.callPackage target
> +  inherit (qtbase) qtDocPrefix qtQmlPrefix qtPluginPrefix;
> +
> +  patches = [
> +    ./qarma-qt6.patch
> +  ];
> +
> +  patchPhase = ''

Currently the above patch is not applied.

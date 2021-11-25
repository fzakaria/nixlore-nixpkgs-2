From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Thu, 25 Nov 2021 19:21:42 +0000
Message-ID: <141883.rc757097067@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc756807008@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc756807008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r757097067
X-GitHub-Login: milahu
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

fixed in 591178c668a28882b402538d4365b7342b751b7b

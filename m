From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildFHSUserEnvBubblewrap: append graphics share to XDG_DATA_DIR
Date: Mon, 21 Mar 2022 17:43:02 +0000
Message-ID: <164206.rc831382482@nixpkgs.nixlore.dev>
In-Reply-To: <164206.patch.2ef5757e68e7@nixpkgs.nixlore.dev>
References: <164206@nixpkgs.nixlore.dev> <164206.patch.2ef5757e68e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164206#discussion_r831382482
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/env.nix b/pkgs/build-support/build-fhs-userenv/env.nix
> @@ -60,6 +60,9 @@ let
>      export PATH="/run/wrappers/bin:/usr/bin:/usr/sbin:$PATH"
>      export TZDIR='/etc/zoneinfo'
>  
> +    # XDG_DATA_DIRS is used by pressure-vessel (steam proton) and vulkan loaders to find the corresponding icd

this isn't the bubblewrap file https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/build-fhs-userenv-bubblewrap

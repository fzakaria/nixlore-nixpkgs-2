From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-histdb: init at unstable-2022-01-18
Date: Sun, 17 Sep 2023 08:56:47 +0000
Message-ID: <254662.rc1328065414@nixpkgs.nixlore.dev>
In-Reply-To: <254662.rc1327957183@nixpkgs.nixlore.dev>
References: <254662@nixpkgs.nixlore.dev> <254662.rc1327957183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254662#discussion_r1328065414
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-histdb/package.nix b/pkgs/by-name/zs/zsh-histdb/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-PQIFF8kz+baqmZWiSr+wc4EleZ/KD8Y+lxW2NT35/bg=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/zsh-histdb
> +    cp -r $src/* $out/share/zsh-histdb/

I don't think so,  seems this requires the plugin been added to some specific repo and have some specific directory structure?

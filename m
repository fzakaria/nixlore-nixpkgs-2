From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] game-devices-udev-rules: init at 0.21
Date: Thu, 29 Jun 2023 11:11:15 +0000
Message-ID: <239974.rc1246478614@nixpkgs.nixlore.dev>
In-Reply-To: <239974.patch.33d5a0fa90fb@nixpkgs.nixlore.dev>
References: <239974@nixpkgs.nixlore.dev> <239974.patch.33d5a0fa90fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239974#discussion_r1246478614
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/game-devices-udev-rules/default.nix b/pkgs/os-specific/linux/game-devices-udev-rules/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "game-devices-udev";
> +    rev = version;
> +    hash = "sha256-Yy91yDF5BSDTTlr/Pj8e0UklPooEdzvRW8mkhdHtHVo=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +  install -Dm444 -t "$out/lib/udev/rules.d" *.rules

The indentation is a bit off. Also please squash the commits.

From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] game-devices-udev-rules: init at 0.21
Date: Thu, 29 Jun 2023 14:12:08 +0000
Message-ID: <239974.rc1246679843@nixpkgs.nixlore.dev>
In-Reply-To: <239974.rc1246478614@nixpkgs.nixlore.dev>
References: <239974@nixpkgs.nixlore.dev> <239974.rc1246478614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239974#discussion_r1246679843
X-GitHub-Login: keenanweaver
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

Fixed. Thought I squashed them, but it's not showing. I'll see if I can figure that out.

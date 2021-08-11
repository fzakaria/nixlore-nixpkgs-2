From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdin-cli: init at 3.6.4
Date: Wed, 11 Aug 2021 19:17:25 +0000
Message-ID: <133178.rc687106902@nixpkgs.nixlore.dev>
In-Reply-To: <133178.rc686740523@nixpkgs.nixlore.dev>
References: <133178@nixpkgs.nixlore.dev> <133178.rc686740523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133178#discussion_r687106902
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/crowdin-cli/default.nix b/pkgs/tools/text/crowdin-cli/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    gnugrep
> +  git
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D crowdin-cli.jar $out/lib/crowdin-cli.jar

I looked at the `umlet` package and the jar is directly under `lib/` but I don't know if that is a good example.

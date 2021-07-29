From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rott: init at 1.1.2
Date: Thu, 29 Jul 2021 11:33:13 +0000
Message-ID: <131864.rc679068600@nixpkgs.nixlore.dev>
In-Reply-To: <131864.rc678923616@nixpkgs.nixlore.dev>
References: <131864@nixpkgs.nixlore.dev> <131864.rc678923616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131864#discussion_r679068600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rott/default.nix b/pkgs/games/rott/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    EOF
> +
> +    chmod +x $out/bin/launch-rott
> +
> +    runHook postInstall
> +  '';
> +
> +  desktopItems = [ desktopItem ];

We only move things to let in to prevent them being imported into envs. That is not the case here.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koules: init at 1.4
Date: Thu, 18 Mar 2021 20:22:55 +0000
Message-ID: <108990.rc597216268@nixpkgs.nixlore.dev>
In-Reply-To: <108990.patch.03b659b9b25f@nixpkgs.nixlore.dev>
References: <108990@nixpkgs.nixlore.dev> <108990.patch.03b659b9b25f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108990#discussion_r597216268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/koules/default.nix b/pkgs/games/koules/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 xkoules $out/bin/xkoules
> +    install -Dm755 koules.sndsrv.linux $out/lib/koules.sndsrv.linux
> +    install -m644 sounds/* $out/lib/
> +    install -Dm644 xkoules.6 $/out/share/man/man6/xkoules.6

Please use installManPage.

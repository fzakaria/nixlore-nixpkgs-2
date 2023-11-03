From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creep2: init at unstable-2021-03-25
Date: Fri, 03 Nov 2023 14:01:07 +0000
Message-ID: <243959.rc1381726319@nixpkgs.nixlore.dev>
In-Reply-To: <243959.patch.10cf73beedd1@nixpkgs.nixlore.dev>
References: <243959@nixpkgs.nixlore.dev> <243959.patch.10cf73beedd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243959#discussion_r1381726319
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/creep2/default.nix b/pkgs/data/fonts/creep2/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 creep2.otb creep2-11.bdf -t "$out/share/fonts/misc/"
> +    insll -Dm644 creep2.ttf -t "$out/share/fonts/truetype"

```suggestion
    install -Dm644 creep2.ttf -t "$out/share/fonts/truetype"
```

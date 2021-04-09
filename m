From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yapesdl: init at 0.70.2
Date: Fri, 09 Apr 2021 19:40:19 +0000
Message-ID: <118922.rc610866003@nixpkgs.nixlore.dev>
In-Reply-To: <118922.patch.cc3060f5e86a@nixpkgs.nixlore.dev>
References: <118922@nixpkgs.nixlore.dev> <118922.patch.cc3060f5e86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118922#discussion_r610866003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yapesdl/default.nix b/pkgs/misc/emulators/yapesdl/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    SDL2
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install --directory $out/bin $out/share/doc/$pname
> +    install yapesdl $out/bin/
> +    install README.SDL $out/share/doc/$pname/

```suggestion
    install yapesdl -d $out/bin/
    install README.SDL -d $out/share/doc/$pname/
```

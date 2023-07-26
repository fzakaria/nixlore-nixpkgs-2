From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fx_cast_bridge: adopt buildNpmPackage; rename to fx-cast-bridge
Date: Wed, 26 Jul 2023 16:47:03 +0000
Message-ID: <245562.rc1275239498@nixpkgs.nixlore.dev>
In-Reply-To: <245562.r1548187816@nixpkgs.nixlore.dev>
References: <245562@nixpkgs.nixlore.dev> <245562.r1548187816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245562#discussion_r1275239498
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fx_cast/bridge.nix b/pkgs/tools/misc/fx_cast/bridge.nix
> @@ -0,0 +1,55 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Implementation of the Chrome Sender API (Chromecast) within Firefox";
> +    homepage = "https://hensm.github.io/fx_cast/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ dtzWill kevincox pedrohlc ];

```suggestion
    maintainers = with maintainers; [ dtzWill pedrohlc ];
```

Do you mind rolling this into the change. I no longer user fx-cast so won't be maintaining it anymore.

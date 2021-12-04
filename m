From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Sat, 04 Dec 2021 14:07:22 +0000
Message-ID: <148541.rc762430105@nixpkgs.nixlore.dev>
In-Reply-To: <148541.patch.7d1d2fe2f8c9@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.patch.7d1d2fe2f8c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r762430105
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -0,0 +1,200 @@
> [...]
> +      default = false;
> +    };
> +
> +    web-ui = mkOption {
> +      type = types.submodule {
> +        options = {
> +          enable = mkEnableOption
> +            "Wheter to start the web-ui. This is the preffered way of configuring things such as the steam guard token.";

```suggestion
          enable = mkEnableOption "the web-ui. This is the prefered way of configuring things such as the steam guard token";
```

See the [definition](https://github.com/NixOS/nixpkgs/blob/5ffc8289121c7e47c699dc70e17600bb11e790a6/lib/options.nix#L98) for explanation.

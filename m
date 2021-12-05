From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Sun, 05 Dec 2021 00:27:56 +0000
Message-ID: <148541.rc762494052@nixpkgs.nixlore.dev>
In-Reply-To: <148541.patch.7d1d2fe2f8c9@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.patch.7d1d2fe2f8c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r762494052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -0,0 +1,203 @@
> [...]
> +      });
> +      description = ''
> +        Bots name and configuration.
> +      '';
> +      example = {
> +        exampleBot = {
> +          username = "alice";
> +          passwordFile = "/my/super/secret/password";

```suggestion
          passwordFile = "/var/lib/asf/secrets/password";
```
Shouldn't hurt to give an example you can copy.

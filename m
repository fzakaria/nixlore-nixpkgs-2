From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add cachix watch-store service
Date: Mon, 17 Oct 2022 16:03:55 +0000
Message-ID: <196417.rc997251737@nixpkgs.nixlore.dev>
In-Reply-To: <196417.patch.dc529302fecd@nixpkgs.nixlore.dev>
References: <196417@nixpkgs.nixlore.dev> <196417.patch.dc529302fecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196417#discussion_r997251737
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/cachix-watch-store.nix b/nixos/modules/services/system/cachix-watch-store.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.services.cachix-watch-store;
> +in
> +{
> +  meta.maintainers = [ lib.maintainers.jfroche ];

```suggestion
  meta.maintainers = [ lib.maintainers.jfroche lib.maintainers.domenkozar ];
```

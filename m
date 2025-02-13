From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vsmartcard-vpcd, vsmartcard-pcsc-relay: init at 0.9-unstable-2025-01-25, nixos/vsmartcard-vpcd: init
Date: Thu, 13 Feb 2025 18:33:13 +0000
Message-ID: <194957.rc1955033321@nixpkgs.nixlore.dev>
In-Reply-To: <194957.patch.94a66f9416b8@nixpkgs.nixlore.dev>
References: <194957@nixpkgs.nixlore.dev> <194957.patch.94a66f9416b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194957#discussion_r1955033321
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/vsmartcard-vpcd.nix b/nixos/modules/services/development/vsmartcard-vpcd.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +let
> +
> +  cfg = config.services.vsmartcard-vpcd;
> +
> +in
> +{
> +

```suggestion
  meta.maintainers = with lib.maintainers; [ stargate01 ];
```

From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragnarwm: init at 1.3.1
Date: Sun, 20 Aug 2023 07:08:31 +0000
Message-ID: <247909.rc1299317836@nixpkgs.nixlore.dev>
In-Reply-To: <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
References: <247909@nixpkgs.nixlore.dev> <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247909#discussion_r1299317836
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/ragnarwm.nix b/nixos/modules/services/x11/window-managers/ragnarwm.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    services.xserver.windowManager.session = singleton
> +      { name = "ragnarwm";

`nixpkgs-fmt`:
```suggestion
      {
        name = "ragnarwm";
```

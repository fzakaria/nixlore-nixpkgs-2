From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sun, 06 Sep 2020 15:15:35 +0000
Message-ID: <97256.rc484081830@nixpkgs.nixlore.dev>
In-Reply-To: <97256.rc484081562@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.rc484081562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r484081830
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -0,0 +1,260 @@
> [...]
> +
> +      # Default services
> +      hardware.bluetooth.enable = mkDefault true;
> +      hardware.pulseaudio.enable = mkDefault true;
> +      security.polkit.enable = true;
> +      services.accounts-daemon.enable = true;
> +      services.bamf.enable = true;
> +      services.tumbler.enable = mkDefault true;

```suggestion
      services.bamf.enable = true;
```

From: "enolan" <enolan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xidlehook: new service
Date: Sat, 31 Jul 2021 00:51:07 +0000
Message-ID: <103857.rc680281371@nixpkgs.nixlore.dev>
In-Reply-To: <103857.patch.1c4bcd47777d@nixpkgs.nixlore.dev>
References: <103857@nixpkgs.nixlore.dev> <103857.patch.1c4bcd47777d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103857#discussion_r680281371
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
> @@ -0,0 +1,147 @@
> [...]
> +
> +        timerPkgs = mkOption {
> +          default = with pkgs; [ xorg.xrandr gawk i3lock-fancy-rapid ];
> +          description = "Packages added to PATH for the timer commands.";
> +        };
> +
> +        timers = mkOption {
> +          default = let

```suggestion
          default = let
```

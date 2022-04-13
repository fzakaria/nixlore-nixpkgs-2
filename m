From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xfce4: option to disable xfce4-screensaver
Date: Wed, 13 Apr 2022 12:09:50 +0000
Message-ID: <168196.rc849408548@nixpkgs.nixlore.dev>
In-Reply-To: <168196.patch.e76aa74c2824@nixpkgs.nixlore.dev>
References: <168196@nixpkgs.nixlore.dev> <168196.patch.e76aa74c2824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168196#discussion_r849408548
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
> @@ -109,6 +114,7 @@ in
>        (thunar.override { thunarPlugins = cfg.thunarPlugins; })
>      ] # TODO: NetworkManager doesn't belong here
>        ++ optional config.networking.networkmanager.enable networkmanagerapplet
> +      ++ optional config.enableScreensaver xfce4-screensaver

```suggestion
      ++ optional cfg.enableScreensaver xfce4-screensaver
```

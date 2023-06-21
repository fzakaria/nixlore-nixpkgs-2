From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pcscd: suggest yubikey-personalization, fix restartTriggers
Date: Wed, 21 Jun 2023 12:19:30 +0000
Message-ID: <238474.rc1236908204@nixpkgs.nixlore.dev>
In-Reply-To: <238474.rc1235550971@nixpkgs.nixlore.dev>
References: <238474@nixpkgs.nixlore.dev> <238474.rc1235550971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238474#discussion_r1236908204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
> @@ -60,7 +54,7 @@ in
>  
>      systemd.services.pcscd = {
>        environment.PCSCLITE_HP_DROPDIR = pluginEnv;
> -      restartTriggers = [ "/etc/reader.conf" ];
> +      restartTriggers = [ cfgFile ];

```suggestion
```

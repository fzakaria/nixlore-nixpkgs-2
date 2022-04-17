From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm-sensors: rename from lm_sensors to match the package's name
Date: Sun, 17 Apr 2022 03:55:08 +0000
Message-ID: <168998.rc851698816@nixpkgs.nixlore.dev>
In-Reply-To: <168998.patch.80a2b36c1918@nixpkgs.nixlore.dev>
References: <168998@nixpkgs.nixlore.dev> <168998.patch.80a2b36c1918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168998#discussion_r851698816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fancontrol.nix b/nixos/modules/services/hardware/fancontrol.nix
> @@ -35,11 +35,11 @@ in
>        documentation = [ "man:fancontrol(8)" ];
>        description = "software fan control";
>        wantedBy = [ "multi-user.target" ];
> -      after = [ "lm_sensors.service" ];
> +      after = [ "lm-sensors.service" ];

I am not sure from where that file is coming and if it is renamed.

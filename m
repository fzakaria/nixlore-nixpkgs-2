From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: Add Olimex A20 OLinuXino Lime2 with eMMC
Date: Thu, 03 Mar 2022 16:55:06 +0000
Message-ID: <162605.rc818859216@nixpkgs.nixlore.dev>
In-Reply-To: <162605.patch.3cee68f91680@nixpkgs.nixlore.dev>
References: <162605@nixpkgs.nixlore.dev> <162605.patch.3cee68f91680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162605#discussion_r818859216
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23239,6 +23239,7 @@ with pkgs;
>      buildUBoot
>      ubootTools
>      ubootA20OlinuxinoLime
> +    ubootA20OlinuxinoLime2

```suggestion
    ubootA20OlinuxinoLime2EMMC
```

(See other comment))

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/misc: add VARIANT_ID for enriching /etc/os-release
Date: Wed, 04 Jan 2023 18:01:04 +0000
Message-ID: <209064.rc1061751729@nixpkgs.nixlore.dev>
In-Reply-To: <209064.patch.5464e0a01826@nixpkgs.nixlore.dev>
References: <209064@nixpkgs.nixlore.dev> <209064.patch.5464e0a01826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209064#discussion_r1061751729
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
> @@ -20,6 +20,7 @@ with lib;
>      ];
>  
>    config = {
> +    system.nixos.variant_id = "installer";

```suggestion
    system.nixos.variant_id = lib.mkDefault "installer";
```

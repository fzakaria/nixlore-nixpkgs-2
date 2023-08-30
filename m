From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modemmanager: support additional FCC unlock scripts
Date: Wed, 30 Aug 2023 09:56:36 +0000
Message-ID: <252283.rc1310014469@nixpkgs.nixlore.dev>
In-Reply-To: <252283.patch.5d3ca06db30c@nixpkgs.nixlore.dev>
References: <252283@nixpkgs.nixlore.dev> <252283.patch.5d3ca06db30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252283#discussion_r1310014469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -369,16 +369,38 @@ in {
> [...]
>          type = types.bool;
>          default = false;
>          description = lib.mdDoc ''
> -          Enable FCC unlock procedures. Since release 1.18.4, the ModemManager daemon no longer
> +          Enable FCC unlock procedures shipped with ModemManager.
> +          Since release 1.18.4, the ModemManager daemon no longer
>            automatically performs the FCC unlock procedure by default. See
>            [the docs](https://modemmanager.org/docs/modemmanager/fcc-unlock/)

```suggestion
          [the modemmanager docs](https://modemmanager.org/docs/modemmanager/fcc-unlock/)
```

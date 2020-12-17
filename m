From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsa: init at unstable-2020-12-16
Date: Thu, 17 Dec 2020 10:29:18 +0000
Message-ID: <91203.rc544979383@nixpkgs.nixlore.dev>
In-Reply-To: <91203.patch.0d0ff21f2f25@nixpkgs.nixlore.dev>
References: <91203@nixpkgs.nixlore.dev> <91203.patch.0d0ff21f2f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91203#discussion_r544979383
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/keyboard/zsa.nix b/nixos/modules/hardware/keyboard/zsa.nix
> @@ -0,0 +1,27 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Enables udev rules for keyboards from ZSA like the ErgoDox EZ and Planck EZ.
> +        You need it when you want to flash a new configuration on the keyboard
> +        or use their live training in the browser.
> +        Access to the keyboard is granted to users in the "plugdev" group.
> +        You may want to install the wally-cli package.

```suggestion
        Enables udev rules for keyboards from ZSA like the ErgoDox EZ, Planck EZ and Moonlander Mark I.
        You need it when you want to flash a new configuration on the keyboard
        or use their live training in the browser.
        Access to the keyboard is granted to users in the "plugdev" group.
        You may want to install the wally-cli package.
```

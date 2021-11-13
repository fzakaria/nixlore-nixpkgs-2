From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] UHK-agent: Support for Ultimate Hacking Keyboard udev-rules and configuration application
Date: Sat, 13 Nov 2021 01:20:40 +0000
Message-ID: <132420.rc748662213@nixpkgs.nixlore.dev>
In-Reply-To: <132420.patch.51e3445a07f0@nixpkgs.nixlore.dev>
References: <132420@nixpkgs.nixlore.dev> <132420.patch.51e3445a07f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132420#discussion_r748662213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/keyboard/uhk.nix b/nixos/modules/hardware/keyboard/uhk.nix
> @@ -0,0 +1,22 @@
> [...]
> +in
> +{
> +  options.hardware.keyboard.uhk = {
> +    enable = mkEnableOption ''
> +    non-root access to the firmware of UHK keyboards.
> +    You need it when you want to flash a new firmware on the keyboard.
> +    Access to the keyboard is granted to users in the "input" group.
> +    You may want to install the uhk-agent package.

```suggestion
      non-root access to the firmware of UHK keyboards.
      You need it when you want to flash a new firmware on the keyboard.
      Access to the keyboard is granted to users in the "input" group.
      You may want to install the uhk-agent package.
```

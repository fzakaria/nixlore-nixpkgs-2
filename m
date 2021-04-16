From: "iosmanthus" <iosmanthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patch `bluez` to fix device disconnecting issues.
Date: Fri, 16 Apr 2021 17:51:29 +0000
Message-ID: <117663.c821346558@nixpkgs.nixlore.dev>
In-Reply-To: <117663@nixpkgs.nixlore.dev>
References: <117663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117663#issuecomment-821346558
X-GitHub-Login: iosmanthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @iosmanthus did you manage to test latest unstable with firmware I've mentioned? Can we close this issue?
> 
> 
> the firmware override that works for me:
> ```nix
>   hardware.firmware = with pkgs; [
>     sof-firmware
>     (firmwareLinuxNonfree.overrideAttrs (oldAttrs: rec {
>       version = "2020-12-18";
>       outputHash = "sha256-hgTfrOmKKpVK+qGuaFtFURLCwcG/cCiT4UYx7qCw+9w=";
>     }))
>   ];
> ```

yes,it works! closing it. THX

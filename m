From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Wed, 01 Sep 2021 09:47:28 +0000
Message-ID: <126713.rc700056689@nixpkgs.nixlore.dev>
In-Reply-To: <126713.patch.5c666cdf6261@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.patch.5c666cdf6261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r700056689
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -242,113 +229,252 @@ def _perform_ocr_on_screenshot(
> [...]
> -            net_backend += "," + args["netBackendArgs"]
> 
> -        if "netFrontendArgs" in args:
> -            net_frontend += "," + args["netFrontendArgs"]
> +class NixStartScript(StartCommand):
> +    """A start script from nixos/modules/virtualiation/qemu-vm.nix
> +    that also satisfies the requirement of the BaseStartCommand.
> +    These nix command have the particular charactersitic that the

```suggestion
    These Nix commands have the particular charactersitic that the
```

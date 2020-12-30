From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentabletdriver: init at 0.4.2/add module
Date: Wed, 30 Dec 2020 13:07:26 +0000
Message-ID: <107638.rc550189043@nixpkgs.nixlore.dev>
In-Reply-To: <107638.patch.791ef2e848cd@nixpkgs.nixlore.dev>
References: <107638@nixpkgs.nixlore.dev> <107638.patch.791ef2e848cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107638#discussion_r550189043
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/opentabletdriver.nix b/nixos/modules/hardware/opentabletdriver.nix
> @@ -0,0 +1,58 @@
> [...]
> +  options = {
> +    hardware.opentabletdriver = {
> +      enable = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = ''
> +          Enable OpenTabletDriver udev rules and blacklist kernel modules known
> +          to conflict with OpenTabletDriver.

This also starts the service. Maybe just say "enable"? Although the blacklist warning does seem interesting.

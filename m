From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentabletdriver: init at 0.4.2/add module
Date: Wed, 30 Dec 2020 13:15:02 +0000
Message-ID: <107638.rc550191075@nixpkgs.nixlore.dev>
In-Reply-To: <107638.rc550189043@nixpkgs.nixlore.dev>
References: <107638@nixpkgs.nixlore.dev> <107638.rc550189043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107638#discussion_r550191075
X-GitHub-Login: thiagokokada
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

@kevincox Fixed description, WDYT?

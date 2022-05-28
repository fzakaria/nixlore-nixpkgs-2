From: "MatthiasBenaets" <MatthiasBenaets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new-lg4ff: init at 0.3.3
Date: Sat, 28 May 2022 18:16:22 +0000
Message-ID: <174956.rc884163820@nixpkgs.nixlore.dev>
In-Reply-To: <174956.rc884145957@nixpkgs.nixlore.dev>
References: <174956@nixpkgs.nixlore.dev> <174956.rc884145957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174956#discussion_r884163820
X-GitHub-Login: MatthiasBenaets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/new-lg4ff.nix b/nixos/modules/hardware/new-lg4ff.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.hardware.new-lg4ff;
> +in {
> +  options.hardware.new-lg4ff = {
> +    enable = mkEnableOption "new-lg4ff";

I agree. I've made the required changes.
It should now just work when adding the package to `environment.systemPackages`.
My apologies for the many revisions. I'm still figuring everything out and pretty much use existing packages and nix-template as a reference.
This package is mainly used by sim-racers with Logitech racing wheels that don't have a fully-fledged kernel driver. This will enable force feedback on these wheels and add extra functionalities.

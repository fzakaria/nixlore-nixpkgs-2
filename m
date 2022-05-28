From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new-lg4ff: init at 0.3.3
Date: Sat, 28 May 2022 20:30:33 +0000
Message-ID: <174956.rc884175654@nixpkgs.nixlore.dev>
In-Reply-To: <174956.rc884145957@nixpkgs.nixlore.dev>
References: <174956@nixpkgs.nixlore.dev> <174956.rc884145957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174956#discussion_r884175654
X-GitHub-Login: SuperSandro2000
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

If its just added to systemPackages then I don't think we need the module.

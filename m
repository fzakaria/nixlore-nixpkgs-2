From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ucarp: init at 1.5.2 / nixos/ucarp: init / nixos/test/ucarp: init
Date: Tue, 15 Jun 2021 02:46:28 +0000
Message-ID: <126785.rc651407703@nixpkgs.nixlore.dev>
In-Reply-To: <126785.patch.8673a40eda67@nixpkgs.nixlore.dev>
References: <126785@nixpkgs.nixlore.dev> <126785.patch.8673a40eda67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126785#discussion_r651407703
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ucarp.nix b/nixos/modules/services/networking/ucarp.nix
> @@ -0,0 +1,166 @@
> [...]
> +  );
> +in {
> +  options.networking.ucarp = {
> +    enable = mkEnableOption "ucarp, userspace implementation of CARP";
> +
> +    interface = mkOption {
> +      type = types.str;
> +      description = "Network interface to bind to";

`description` fields in `mkOption` should end with a period.

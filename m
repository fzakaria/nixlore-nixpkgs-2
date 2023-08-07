From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dae: init
Date: Mon, 07 Aug 2023 05:42:06 +0000
Message-ID: <247358.rc1285397941@nixpkgs.nixlore.dev>
In-Reply-To: <247358.rc1285237002@nixpkgs.nixlore.dev>
References: <247358@nixpkgs.nixlore.dev> <247358.rc1285237002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247358#discussion_r1285397941
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dae.nix b/nixos/modules/services/networking/dae.nix
> @@ -0,0 +1,42 @@
> [...]
> +  options = {
> +    services.dae = {
> +      enable = lib.options.mkEnableOption (lib.mdDoc "the dae service");
> +    };
> +  };
> +
> +  config = lib.mkIf config.services.dae.enable {
> +    environment.systemPackages = [ pkgs.dae ];

Thanks!

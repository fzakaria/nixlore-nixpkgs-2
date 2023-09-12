From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frp: init frp module with a test
Date: Tue, 12 Sep 2023 14:49:40 +0000
Message-ID: <253995.rc1323164388@nixpkgs.nixlore.dev>
In-Reply-To: <253995.rc1323038365@nixpkgs.nixlore.dev>
References: <253995@nixpkgs.nixlore.dev> <253995.rc1323038365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253995#discussion_r1323164388
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
> @@ -0,0 +1,99 @@
> [...]
> +    services.frp = {
> +      enable = mkEnableOption (lib.mdDoc "");
> +
> +      package = mkPackageOptionMD pkgs "frp" { };
> +
> +      role = mkOption {
> +        type = types.enum [ "server" "client" ];
> +        default = "server";

Default have been remove.

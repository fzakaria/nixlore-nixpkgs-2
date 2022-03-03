From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pacemaker: init
Date: Thu, 03 Mar 2022 22:38:46 +0000
Message-ID: <162535.rc819121050@nixpkgs.nixlore.dev>
In-Reply-To: <162535.patch.a60ab35dd653@nixpkgs.nixlore.dev>
References: <162535@nixpkgs.nixlore.dev> <162535.patch.a60ab35dd653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162535#discussion_r819121050
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/corosync/default.nix b/nixos/modules/services/cluster/corosync/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +  options.services.corosync = {
> +    enable = mkEnableOption "corosync";
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.corosync;
> +      defaultText = literalExpression "pkgs.corosync";
> +      description = "Package that should be used for corosync";

`description` values in `mkOption` should end in a period.

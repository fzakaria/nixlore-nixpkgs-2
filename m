From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-scheduler: init at 2.0.1
Date: Sat, 08 Oct 2022 21:46:11 +0000
Message-ID: <195082.rc990698851@nixpkgs.nixlore.dev>
In-Reply-To: <195082.patch.549fd5352035@nixpkgs.nixlore.dev>
References: <195082@nixpkgs.nixlore.dev> <195082.patch.549fd5352035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195082#discussion_r990698851
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/system76-scheduler.nix b/nixos/modules/services/desktops/system76-scheduler.nix
> @@ -0,0 +1,102 @@
> [...]
> +    services.system76-scheduler = {
> +      enable = lib.mkEnableOption (lib.mdDoc "system76-scheduler");
> +
> +      package = lib.mkOption {
> +        type = lib.types.package;
> +        default = config.boot.kernelPackages.system76-scheduler;
> +        defaultText = lib.literalExpression "config.boot.kernelPackages.system76-scheduler";
> +        description = lib.mdDoc "Which System76-Scheduler package to use";

Such `description`s should end with period.

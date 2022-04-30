From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Sat, 30 Apr 2022 17:08:23 +0000
Message-ID: <169966.rc862377000@nixpkgs.nixlore.dev>
In-Reply-To: <169966.rc862090470@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.rc862090470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r862377000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vmware-host.nix b/nixos/modules/virtualisation/vmware-host.nix
> @@ -0,0 +1,182 @@
> [...]
> +  options = {
> +    virtualisation.vmware.host = {
> +      enable = mkEnableOption "Enable VMWare host virtualisation";
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.vmware-workstation;
> +        defaultText = literalExpression "pkgs.vmware-workstation";
> +        description = ''VMWare host virtualisation package to use

Except that we don't have a 80 chars line limit. Just keep it reasonable.

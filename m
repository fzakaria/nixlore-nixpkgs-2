From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Mon, 02 May 2022 23:36:49 +0000
Message-ID: <169966.rc863259985@nixpkgs.nixlore.dev>
In-Reply-To: <169966.rc862090470@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.rc862090470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r863259985
X-GitHub-Login: WolfangAukang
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

I wouldn't worry about the description content as it explains what needs to be done. Take for example `nixos/modules/security/dhparams.nix` which uses the same note paragraph and it is lengthy. What you could try to fix is the format of the written text (like smaller lines and separating paragraphs).

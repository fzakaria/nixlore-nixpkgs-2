From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/vault: init
Date: Thu, 01 Sep 2022 22:55:22 +0000
Message-ID: <129426.rc961162543@nixpkgs.nixlore.dev>
In-Reply-To: <129426.patch.6934a3f8d8d4@nixpkgs.nixlore.dev>
References: <129426@nixpkgs.nixlore.dev> <129426.patch.6934a3f8d8d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129426#discussion_r961162543
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
> @@ -0,0 +1,340 @@
> [...]
> +    services.vault-agent = {
> +      enable = mkEnableOption "Vault agent";
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.vault;
> +        defaultText = "pkgs.vault";
> +        description = "This option specifies the vault package to use.";

`HashiCorp Vault` would be clearer I think

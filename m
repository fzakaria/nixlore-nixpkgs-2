From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Disk quota module
Date: Sat, 02 Apr 2022 18:51:23 +0000
Message-ID: <166575.rc841107611@nixpkgs.nixlore.dev>
In-Reply-To: <166575.patch.61d6b238df95@nixpkgs.nixlore.dev>
References: <166575@nixpkgs.nixlore.dev> <166575.patch.61d6b238df95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166575#discussion_r841107611
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/quotas.nix b/nixos/modules/tasks/filesystems/quotas.nix
> @@ -0,0 +1,115 @@
> [...]
> +{
> +  options.quotas = {
> +    enable = mkEnableOption "Disk Quotas";
> +    fileSystems = mkOption {
> +      type = types.attrsOf (types.submodule {
> +        options = {
> +          enable = mkEnableOption "Disk quota for this filesystem";
> +          userquotas = mkOption {

`qutoas` is redundant in this option (and in the next)

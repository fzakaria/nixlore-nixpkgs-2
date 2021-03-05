From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noisetorch: init
Date: Fri, 05 Mar 2021 16:46:26 +0000
Message-ID: <114015.rc588460872@nixpkgs.nixlore.dev>
In-Reply-To: <114015.patch.a850d14bc255@nixpkgs.nixlore.dev>
References: <114015@nixpkgs.nixlore.dev> <114015.patch.a850d14bc255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114015#discussion_r588460872
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/noisetorch.nix b/nixos/modules/programs/noisetorch.nix
> @@ -0,0 +1,25 @@
> [...]
> +  options.programs.noisetorch = {
> +    enable = mkEnableOption "noisetorch + setcap wrapper";
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.noisetorch;
> +      description = ''
> +        The package to use.

I think description should be fixed

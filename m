From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Fri, 17 Mar 2023 06:30:07 +0000
Message-ID: <219942.rc1139822701@nixpkgs.nixlore.dev>
In-Reply-To: <219942.patch.4bfc173d8f33@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.patch.4bfc173d8f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1139822701
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/druid/default.nix b/nixos/modules/services/cluster/druid/default.nix
> @@ -0,0 +1,210 @@
> [...]
> +        and the possibility of unexpected behavior caused by inconsistent versions across a cluster when disabling this option.
> +      '';
> +      default = false;
> +    };
> +    config = mkOption {
> +      default = { };
> +      type = types.attrsOf types.anything;
> +      description = mdDoc "(key=value) Configuration to be written to runtime.properties of the druid ${serviceName}";

please link to documentation that shows available options

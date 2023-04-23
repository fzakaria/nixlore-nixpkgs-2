From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Sun, 23 Apr 2023 22:20:16 +0000
Message-ID: <187507.rc1174661265@nixpkgs.nixlore.dev>
In-Reply-To: <187507.patch.449fde8a09f3@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev> <187507.patch.449fde8a09f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#discussion_r1174661265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gamescope.nix b/nixos/modules/programs/gamescope.nix
> @@ -0,0 +1,84 @@
> [...]
> +      '';
> +    };
> +
> +    capSysNice = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = mdDoc ''
> +        Add cap_sys_nice capability to the GameScope binary.

This does not explain when I I would want to set this option.

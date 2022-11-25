From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rosetta: init module
Date: Fri, 25 Nov 2022 15:28:03 +0000
Message-ID: <202847.rc1032551305@nixpkgs.nixlore.dev>
In-Reply-To: <202847.patch.624ebdc10d47@nixpkgs.nixlore.dev>
References: <202847@nixpkgs.nixlore.dev> <202847.patch.624ebdc10d47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202847#discussion_r1032551305
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/rosetta.nix b/nixos/modules/virtualisation/rosetta.nix
> @@ -0,0 +1,73 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = pkgs.stdenv.hostPlatform.isAarch64;

Can Rosetta work on `aarch64-linux` ? :O

From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hddfancontrol: init at 1.5.1 (plus nixos module)
Date: Wed, 23 Aug 2023 17:36:25 +0000
Message-ID: <239801.rc1303342025@nixpkgs.nixlore.dev>
In-Reply-To: <239801.rc1303324981@nixpkgs.nixlore.dev>
References: <239801@nixpkgs.nixlore.dev> <239801.rc1303324981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239801#discussion_r1303342025
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/hddfancontrol.nix b/nixos/modules/services/hardware/hddfancontrol.nix
> @@ -0,0 +1,67 @@
> [...]
> +  cfg = config.services.hddfancontrol;
> +  types = lib.types;
> +in
> +
> +{
> +  options = {
> +
> +    services.hddfancontrol.enable = lib.mkEnableOption "hddfancontrol daemon";

It seems I comment and you merge it at the same time :)

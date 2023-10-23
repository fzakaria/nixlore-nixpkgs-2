From: "johannwagner" <johannwagner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 20:15:56 +0000
Message-ID: <231065.rc1369220690@nixpkgs.nixlore.dev>
In-Reply-To: <231065.patch.bf5f01ee527f@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.patch.bf5f01ee527f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1369220690
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
> @@ -0,0 +1,205 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +    };
> +  };
> +
> +  config = lib.mkMerge [ (lib.mkIf cfg.enable {
> +    environment.systemPackages = with pkgs; [
> +      fastnetmon-advanced

This is used to get `fcli`?

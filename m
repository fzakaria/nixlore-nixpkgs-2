From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: init at 0.1.1
Date: Thu, 30 Jun 2022 13:35:44 +0000
Message-ID: <179425.rc911035958@nixpkgs.nixlore.dev>
In-Reply-To: <179425.patch.f5f338c8468a@nixpkgs.nixlore.dev>
References: <179425@nixpkgs.nixlore.dev> <179425.patch.f5f338c8468a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179425#discussion_r911035958
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/phylactery.nix b/nixos/modules/services/web-apps/phylactery.nix
> @@ -0,0 +1,51 @@
> [...]
> +      type = types.package;
> +      default = pkgs.phylactery;
> +      defaultText = literalExpression "pkgs.phylactery";
> +      description = "The Phylactery package to use";
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {

Only noticed in my final pass
```suggestion
  config = mkIf cfg.enable {
```

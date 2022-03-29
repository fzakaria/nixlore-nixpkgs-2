From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/_1password: init
Date: Tue, 29 Mar 2022 22:10:19 +0000
Message-ID: <165806.rc837950537@nixpkgs.nixlore.dev>
In-Reply-To: <165806.rc837924136@nixpkgs.nixlore.dev>
References: <165806@nixpkgs.nixlore.dev> <165806.rc837924136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165806#discussion_r837950537
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/_1password.nix b/nixos/modules/programs/_1password.nix
> @@ -0,0 +1,46 @@
> [...]
> +        description = ''
> +          The 1Password CLI derivation to use.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {

Is that necessary? I assume there's no plan on backporting it to 21.11 (because backporting 2.0.0 would be a breaking change anyway), and 22.05 is around the corner.

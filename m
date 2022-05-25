From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 25 May 2022 09:12:46 +0000
Message-ID: <162484.rc881418319@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc875969815@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc875969815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r881418319
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +        };
> +    };
> +
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.keter = keterConfig.keter;
> +    systemd.services.keter-load-bundle = keterConfig.load-keter-bundle;

hehe, yes, turns out airports aren't great for pushing so it didn't end up online even though I made the comment :sweat_smile:

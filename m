From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Sat, 21 May 2022 23:32:22 +0000
Message-ID: <162484.rc878771750@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc875969815@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc875969815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r878771750
X-GitHub-Login: ckiee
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

I was thinking GitHub broke for me, but it's not inlined? Maybe git human error? Forgot to push?

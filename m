From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: init at 1.20.0, tests and module
Date: Wed, 07 Sep 2022 22:32:30 +0000
Message-ID: <190172.rc965352280@nixpkgs.nixlore.dev>
In-Reply-To: <190172.rc965303673@nixpkgs.nixlore.dev>
References: <190172@nixpkgs.nixlore.dev> <190172.rc965303673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190172#discussion_r965352280
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -0,0 +1,247 @@
> [...]
> +      example = "/run/secrets/freshrss";
> +    };
> +
> +    baseUrl = mkOption {
> +      type = types.str;
> +      description = "Default URL for FreshRSS.";
> +      example = "https://freshrss.example.com";
> +    };

The intention is the sysadmin is required to fill in these values. There should be no default.

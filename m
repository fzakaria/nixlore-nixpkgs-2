From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] WIP: chatwoot
Date: Mon, 26 Apr 2021 09:23:38 +0000
Message-ID: <120566.rc620122493@nixpkgs.nixlore.dev>
In-Reply-To: <120566.patch.03a206d5c00f@nixpkgs.nixlore.dev>
References: <120566@nixpkgs.nixlore.dev> <120566.patch.03a206d5c00f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120566#discussion_r620122493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/chatwoot.nix b/nixos/modules/services/misc/chatwoot.nix
> @@ -0,0 +1,155 @@
> [...]
> +        enableACME = true;
> +
> +        locations."/" = {
> +          proxyPass = "http://localhost:${toString cfg.port}";
> +          proxyWebsockets = true;
> +        };
> +      };
> +    };

I am not sure if we should enforce those settings on the end user.

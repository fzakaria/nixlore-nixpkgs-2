From: "arthurl" <arthurl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "Lightweight Music Server" application + service
Date: Tue, 30 Nov 2021 19:41:05 +0000
Message-ID: <147408.rc759603385@nixpkgs.nixlore.dev>
In-Reply-To: <147408.rc759510221@nixpkgs.nixlore.dev>
References: <147408@nixpkgs.nixlore.dev> <147408.rc759510221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147408#discussion_r759603385
X-GitHub-Login: arthurl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/lms.nix b/nixos/modules/services/misc/lms.nix
> @@ -0,0 +1,164 @@
> [...]
> +          proxy_send_timeout 10m;
> +          keepalive_timeout 10m;
> +        '';
> +      };
> +    };
> +
> +    users.users = mkIf (cfg.user == "lms") {
> +      ${cfg.user} = {

I didn't notice it on my editor (emacs). I'll made the change anyway.

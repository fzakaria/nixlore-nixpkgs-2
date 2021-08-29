From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: init code-server-module
Date: Sun, 29 Aug 2021 16:10:17 +0000
Message-ID: <135601.rc698037416@nixpkgs.nixlore.dev>
In-Reply-To: <135601.patch.f4d551c0d434@nixpkgs.nixlore.dev>
References: <135601@nixpkgs.nixlore.dev> <135601.patch.f4d551c0d434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135601#discussion_r698037416
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/code-server.nix b/nixos/modules/services/web-apps/code-server.nix
> @@ -0,0 +1,109 @@
> [...]
> +        # for ping probes
> +        AmbientCapabilities = [ "CAP_NET_RAW" ];
> +
> +      };
> +
> +    };
> +
> +    users.users.code-server =

Please ensure a group exists as well.

From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Xray package, mostly a copy of v2ray, but with better UDP support
Date: Mon, 24 Oct 2022 15:02:13 +0000
Message-ID: <197072.rc1003426120@nixpkgs.nixlore.dev>
In-Reply-To: <197072.rc1002493870@nixpkgs.nixlore.dev>
References: <197072@nixpkgs.nixlore.dev> <197072.rc1002493870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197072#discussion_r1003426120
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +          Either `configFile` or `config` must be specified.
> +
> +          See <https://www.v2fly.org/en_US/config/overview.html>.
> +        '';
> +      };
> +
> +      config = mkOption {

In that case do you need a new service then? Just set the package on the `v2ray` module.

Also, I suggest we go back and cleanup `v2ray` module now to updated NixOS standards.

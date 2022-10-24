From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Xray package, mostly a copy of v2ray, but with better UDP support
Date: Mon, 24 Oct 2022 13:55:08 +0000
Message-ID: <197072.rc1003345329@nixpkgs.nixlore.dev>
In-Reply-To: <197072.rc1002493870@nixpkgs.nixlore.dev>
References: <197072@nixpkgs.nixlore.dev> <197072.rc1002493870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197072#discussion_r1003345329
X-GitHub-Login: iopq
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

I don't want to break the options from v2ray since the config files are interchangeable between the programs (you may want to just change v2 to x when switching to xray)

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/v2ray.nix

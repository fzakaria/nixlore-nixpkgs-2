From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Mon, 05 Sep 2022 13:06:12 +0000
Message-ID: <189807.rc962889099@nixpkgs.nixlore.dev>
In-Reply-To: <189807.patch.7c7a98c22093@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.patch.7c7a98c22093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r962889099
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/uptime-kuma.nix b/nixos/modules/services/monitoring/uptime-kuma.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +      settings = lib.mkOption {
> +        type =
> +          lib.types.submodule { freeformType = with lib.types; attrsOf str; };
> +        default = { };
> +        description = ''
> +          Additionnal configuration for Uptime Kuma, see
> +          <link xlink:href="https://github.com/louislam/uptime-kuma/wiki/Environment-Variables"/>

`Additional` typo ; Prefer `lib.mdDoc` for documentation (using Markdown).

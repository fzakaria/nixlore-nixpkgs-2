From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/navidrome: init module and test
Date: Sun, 06 Dec 2020 13:17:13 +0000
Message-ID: <106008.rc537037117@nixpkgs.nixlore.dev>
In-Reply-To: <106008.rc536934779@nixpkgs.nixlore.dev>
References: <106008@nixpkgs.nixlore.dev> <106008.rc536934779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106008#discussion_r537037117
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -0,0 +1,66 @@
> [...]
> +          Configuration for Navidrome, see <link xlink:href="https://www.navidrome.org/docs/usage/configuration-options/"/> for supported values
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.navidrome = {

In my opinion using the upstream version does not bring a lot more as it's only defining default sanboxing systemd options

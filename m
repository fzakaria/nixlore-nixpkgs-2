From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/navidrome: init module and test
Date: Sun, 06 Dec 2020 13:41:42 +0000
Message-ID: <106008.rc537041491@nixpkgs.nixlore.dev>
In-Reply-To: <106008.rc536934779@nixpkgs.nixlore.dev>
References: <106008@nixpkgs.nixlore.dev> <106008.rc536934779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106008#discussion_r537041491
X-GitHub-Login: aanderse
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

The idea I'm working toward recently is to get people filing PRs against upstream unit files, which will improve the situation across all distros, decrease the maintenance burden in nixpkgs, add peer review from the author(s) of the software, and generally be a good thing.

Given that upstream actually ships a decent unit file it seems likely they would be willing to implement your changes if you filed a PR. This is the ideal scenario and we should really try to work **with** upstream instead of orthogonal to them. I kindly ask you at least reconsider your position on this please :bow:

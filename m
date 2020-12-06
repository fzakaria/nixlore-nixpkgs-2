From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/navidrome: init module and test
Date: Sun, 06 Dec 2020 02:11:09 +0000
Message-ID: <106008.rc536934962@nixpkgs.nixlore.dev>
In-Reply-To: <106008.patch.f78a7f1820e6@nixpkgs.nixlore.dev>
References: <106008@nixpkgs.nixlore.dev> <106008.patch.f78a7f1820e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106008#discussion_r536934962
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -0,0 +1,66 @@
> [...]
> +          Address = "127.0.0.1";
> +          Port = 4533;
> +        };
> +        example = {
> +          MusicFolder = "/mnt/music";
> +        };
> +        description = ''
> +          Configuration for Navidrome, see <link xlink:href="https://www.navidrome.org/docs/usage/configuration-options/"/> for supported values

Missing a trailing period.

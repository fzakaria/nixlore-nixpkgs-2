From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blocky: init
Date: Wed, 26 Jan 2022 12:40:20 +0000
Message-ID: <156763.rc792595907@nixpkgs.nixlore.dev>
In-Reply-To: <156763.patch.6532d3417ea2@nixpkgs.nixlore.dev>
References: <156763@nixpkgs.nixlore.dev> <156763.patch.6532d3417ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156763#discussion_r792595907
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/blocky.nix b/nixos/tests/blocky.nix
> @@ -0,0 +1,53 @@
> [...]
> +          port = 53;
> +          httpPort = 4000;
> +          logLevel = "info";
> +        };
> +      };
> +    };
> +
> +    mixedConf = { ... }: {

I don't understand what this is for. The description mentions merging configuration... there is no merge here.

From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Fri, 11 Sep 2020 19:30:12 +0000
Message-ID: <97372.rc487248196@nixpkgs.nixlore.dev>
In-Reply-To: <97372.rc486988795@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.rc486988795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r487248196
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/timescale-prometheus.nix b/nixos/modules/services/monitoring/timescale-prometheus.nix
> @@ -0,0 +1,272 @@
> [...]
> +      extraOptions = mkOption {
> +        default = [];
> +        type = types.listOf types.str;
> +        example = literalExample ''
> +          [ "-async-acks"
> +          ]
> +        '';
> +        description = ''

Nothing that I'm aware of. I've included `timescale-prometheus -h` output in `tests/timescale-prometheus.nix` for the duration of this merge request.

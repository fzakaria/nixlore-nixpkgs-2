From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solanum: init
Date: Fri, 21 May 2021 17:47:57 +0000
Message-ID: <123828.rc637099260@nixpkgs.nixlore.dev>
In-Reply-To: <123828.rc637013086@nixpkgs.nixlore.dev>
References: <123828@nixpkgs.nixlore.dev> <123828.rc637013086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123828#discussion_r637099260
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/solanum.nix b/nixos/tests/solanum.nix
> @@ -0,0 +1,89 @@
> +let
> +  clients = [
> +    "ircclient1"
> +    "ircclient2"
> +  ];
> +  server = "solanum";
> +  ircPort = 6667;
> +  channel = "nixos-cat";

well the hash get prefixed in the other lines. since this is the same as in the inspirircd test I don't want to have it different here.

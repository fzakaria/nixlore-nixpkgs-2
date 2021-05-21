From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solanum: init
Date: Fri, 21 May 2021 15:33:20 +0000
Message-ID: <123828.rc637013086@nixpkgs.nixlore.dev>
In-Reply-To: <123828.patch.48c16e48aaaa@nixpkgs.nixlore.dev>
References: <123828@nixpkgs.nixlore.dev> <123828.patch.48c16e48aaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123828#discussion_r637013086
X-GitHub-Login: mweinelt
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

```suggestion
  channel = "#nixos-cat";
```

The hash belongs to the channel name. Is that a problem?

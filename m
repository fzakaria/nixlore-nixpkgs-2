From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blocky: init
Date: Wed, 26 Jan 2022 14:18:14 +0000
Message-ID: <156763.rc792682208@nixpkgs.nixlore.dev>
In-Reply-To: <156763.rc792595907@nixpkgs.nixlore.dev>
References: <156763@nixpkgs.nixlore.dev> <156763.rc792595907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156763#discussion_r792682208
X-GitHub-Login: ratsclub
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

> ```yaml
> customDNS:
>   customTTL: 1h
>   mapping:
>     printer.lan: 192.168.178.3,2001:0db8:85a3:08d3:1319:8a2e:0370:7344
> ```
> 
> Then you could run `dig @127.0.0.1 printer.lan`, etc...

I'll try to do something like this. This is my first time doing network related packaging, thanks for pointing it out :sweat_smile:

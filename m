From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmrig: init
Date: Mon, 25 Oct 2021 00:16:24 +0000
Message-ID: <141649.rc735192865@nixpkgs.nixlore.dev>
In-Reply-To: <141649.patch.214f1d2e4a42@nixpkgs.nixlore.dev>
References: <141649@nixpkgs.nixlore.dev> <141649.patch.214f1d2e4a42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141649#discussion_r735192865
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
> @@ -0,0 +1,68 @@
> [...]
> +                "user": "your-wallet",
> +                "keepalive": true,
> +                "tls": true
> +              }
> +            ]
> +          }
> +        '';
> +        description = "Configuration that would go into config.json file";

`description` values in `mkOption` should end with a period.
```suggestion
      description = ''
        XMRig configuration. Refer to
        <link xlink:href="https://xmrig.com/docs/miner/config"/>
        for details on supported values.
      '';
```

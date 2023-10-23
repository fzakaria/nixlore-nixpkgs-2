From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 17:18:12 +0000
Message-ID: <231065.rc1369009457@nixpkgs.nixlore.dev>
In-Reply-To: <231065.rc1368995060@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.rc1368995060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1369009457
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fastnetmon-advanced.nix b/nixos/tests/fastnetmon-advanced.nix
> @@ -0,0 +1,65 @@
> [...]
> +            };
> +          }
> +        '';
> +      };
> +    };
> +    fnm = { ... }: {
> +      networking.firewall.allowedTCPPorts = [ 179 ];
> +      services.fastnetmon-advanced = {

It's not really possible to test that without a license, and it is not a critical function (and we are using [NetMeta](https://github.com/NixOS/nixpkgs/pull/232490) instead in prod ;))

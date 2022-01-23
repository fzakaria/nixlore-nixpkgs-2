From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Groestlcoin: init at 22.0
Date: Sun, 23 Jan 2022 03:37:54 +0000
Message-ID: <156184.rc790213893@nixpkgs.nixlore.dev>
In-Reply-To: <156184.patch.667ff184351c@nixpkgs.nixlore.dev>
References: <156184@nixpkgs.nixlore.dev> <156184.patch.667ff184351c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156184#discussion_r790213893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/groestlcoin/default.nix b/pkgs/applications/blockchains/groestlcoin/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +, pkg-config
> +, util-linux
> +, hexdump
> +, autoSignDarwinBinariesHook
> +, wrapQtAppsHook ? null
> +, boost
> +, libevent
> +, miniupnpc

```suggestion
, miniupnpc_2
```

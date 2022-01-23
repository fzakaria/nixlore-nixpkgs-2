From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Groestlcoin: init at 22.0
Date: Sun, 23 Jan 2022 21:05:04 +0000
Message-ID: <156184.rc790330979@nixpkgs.nixlore.dev>
In-Reply-To: <156184.rc790214532@nixpkgs.nixlore.dev>
References: <156184@nixpkgs.nixlore.dev> <156184.rc790214532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156184#discussion_r790330979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/groestlcoin/default.nix b/pkgs/applications/blockchains/groestlcoin/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +, qtbase ? null
> +, qttools ? null
> +, python3
> +, withGui
> +, withWallet ? true
> +}:
> +
> +with lib;

That is not true. It is used on a lot but not all and it shouldn't be used over the entire package definition because it costs performance.

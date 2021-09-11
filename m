From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmask-vpn: init at 0.21.6
Date: Sat, 11 Sep 2021 02:21:30 +0000
Message-ID: <137247.rc706544211@nixpkgs.nixlore.dev>
In-Reply-To: <137247.patch.7453a7983027@nixpkgs.nixlore.dev>
References: <137247@nixpkgs.nixlore.dev> <137247.patch.7453a7983027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137247#discussion_r706544211
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bitmask-vpn/default.nix b/pkgs/tools/networking/bitmask-vpn/default.nix
> @@ -0,0 +1,148 @@
> [...]
> +, qtdeclarative
> +, qtquickcontrols
> +, qtquickcontrols2
> +, qttools
> +, provider ? "riseup"
> +}:
> +let
> +  version = "0.21.6";

latest seems to be 0.21.8 https://0xacab.org/leap/bitmask-vpn/-/blob/main/CHANGELOG

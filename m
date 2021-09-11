From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmask-vpn: init at 0.21.6
Date: Sat, 11 Sep 2021 14:21:23 +0000
Message-ID: <137247.rc706619015@nixpkgs.nixlore.dev>
In-Reply-To: <137247.rc706544211@nixpkgs.nixlore.dev>
References: <137247@nixpkgs.nixlore.dev> <137247.rc706544211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137247#discussion_r706619015
X-GitHub-Login: ju1m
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

@happysalada , indeed a changelog entry is there, and the milestone is past due, but there is no tag yet: https://0xacab.org/leap/bitmask-vpn/-/tags

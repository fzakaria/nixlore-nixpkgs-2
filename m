From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] evcc: init at 0.107.0; nixos/evcc: init; nixos/tests/evcc: init
Date: Sun, 08 Aug 2021 14:47:02 +0000
Message-ID: <131475.rc684785980@nixpkgs.nixlore.dev>
In-Reply-To: <131475.rc678208428@nixpkgs.nixlore.dev>
References: <131475@nixpkgs.nixlore.dev> <131475.rc678208428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131475#discussion_r684785980
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-automation/evcc/default.nix b/pkgs/servers/home-automation/evcc/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +      coreutils
> +      curl
> +      git
> +      jq
> +      nix-prefetch-git
> +      nix-update
> +      nodePackages.node2nix
> +    ]}

It could, but this cuts out the redundant evaluation that would have to be done by nix-shell.

In this case that's dwarfed by the `node2nix` invocation, so the difference is not significant. I'll assume you don't mean this as a general rule.

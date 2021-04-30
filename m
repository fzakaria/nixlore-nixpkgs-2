From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: Add enable option
Date: Fri, 30 Apr 2021 17:59:35 +0000
Message-ID: <120565.rc624064435@nixpkgs.nixlore.dev>
In-Reply-To: <120565.rc621922475@nixpkgs.nixlore.dev>
References: <120565@nixpkgs.nixlore.dev> <120565.rc621922475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120565#discussion_r624064435
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/without-nix.nix b/nixos/tests/without-nix.nix
> @@ -0,0 +1,37 @@
> [...]
> +      (self: super: {
> +        nix = throw "don't want to use this";
> +      })
> +    ];
> +  };
> +in
> +
> +with import ../lib/testing-python.nix { inherit system pkgs; };

The `pkgs` inherited here is the only one available in `../lib/testing-python.nix`, so why not?

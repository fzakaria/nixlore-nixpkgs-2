From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chkservice: init at 0.3
Date: Fri, 24 Jun 2022 19:17:54 +0000
Message-ID: <178727.rc906337294@nixpkgs.nixlore.dev>
In-Reply-To: <178727.rc905018987@nixpkgs.nixlore.dev>
References: <178727@nixpkgs.nixlore.dev> <178727.rc905018987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178727#discussion_r906337294
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/chkservice/default.nix b/pkgs/tools/admin/chkservice/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    systemd
> +    ncurses
> +  ];
> +
> +  hardeningDisable = [ "format" ];

I think in an ideal world we'd be fixing the package upstream by opening a PR, and then it would make a lot of sense to add a comment here linking to the PR. But since nobody wants to bother with that for such old packages it doesn't matter imo.

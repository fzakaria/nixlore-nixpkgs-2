From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Fri, 29 Oct 2021 10:19:01 +0000
Message-ID: <141650.rc739113785@nixpkgs.nixlore.dev>
In-Reply-To: <141650.patch.0a6d22c6c3f5@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.patch.0a6d22c6c3f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r739113785
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/agate.nix b/nixos/modules/services/web-servers/agate.nix
> @@ -0,0 +1,122 @@
> [...]
> +            cfg.extraCommandLine
> +          ])}";
> +          Restart = "always";
> +          RestartSec = "5s";
> +          User = "agate";
> +          Group = "agate";
> +          NoNewPrivileges = true;
> +          LimitNOFILE = 65536;

I just kept this based on looking at varnish and nginx etc. I can drop this if that's better

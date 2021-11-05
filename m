From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Fri, 05 Nov 2021 14:12:50 +0000
Message-ID: <141650.rc743696349@nixpkgs.nixlore.dev>
In-Reply-To: <141650.rc742957559@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.rc742957559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r743696349
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/agate.nix b/nixos/modules/services/web-servers/agate.nix
> @@ -0,0 +1,122 @@
> [...]
> +          User = "agate";
> +          Group = "agate";
> +          NoNewPrivileges = true;
> +          LimitNOFILE = 65536;
> +        };
> +      };
> +
> +    environment.systemPackages = [ cfg.package ];

I've removed it but still interested in your thoughts. I guess people can just use something else to create their certs or they can just add agate to their packages themselves

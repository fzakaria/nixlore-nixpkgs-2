From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claper: init at 1.1.1
Date: Fri, 18 Nov 2022 01:22:44 +0000
Message-ID: <201607.rc1025899048@nixpkgs.nixlore.dev>
In-Reply-To: <201607.patch.d00267454aae@nixpkgs.nixlore.dev>
References: <201607@nixpkgs.nixlore.dev> <201607.patch.d00267454aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201607#discussion_r1025899048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/claper.nix b/nixos/modules/services/web-apps/claper.nix
> @@ -0,0 +1,133 @@
> [...]
> +            Name of the database to use.
> +          '';
> +        };
> +        url = mkOption {
> +          default = "postgres://claper:claper@127.0.0.1:5432/claper";
> +          type = types.str;
> +          description = lib.mdDoc ''
> +            Path to the UNIX domain-socket to communicate with `postgres`.

the default is not a unix socket path

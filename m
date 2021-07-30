From: "juliosueiras" <juliosueiras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add NordVPN Package and Module
Date: Fri, 30 Jul 2021 19:24:24 +0000
Message-ID: <132082.rc680172291@nixpkgs.nixlore.dev>
In-Reply-To: <132082.rc680116480@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev> <132082.rc680116480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082#discussion_r680172291
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,79 @@
> [...]
> +        ExecStart = "${cfg.package}/bin/nordvpnd";
> +        NonBlocking = "true";
> +        KillMode = "process";
> +        Restart = "on-failure";
> +        RestartSec = "5";
> +        Group = "nordvpn";
> +      };
> +    };

using something like lndir?

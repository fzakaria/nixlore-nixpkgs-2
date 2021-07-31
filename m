From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: init
Date: Sat, 31 Jul 2021 21:47:31 +0000
Message-ID: <131545.rc680413308@nixpkgs.nixlore.dev>
In-Reply-To: <131545.patch.5c2478ba3cc2@nixpkgs.nixlore.dev>
References: <131545@nixpkgs.nixlore.dev> <131545.patch.5c2478ba3cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131545#discussion_r680413308
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
> @@ -0,0 +1,50 @@
> [...]
> +        CapabilityBoundingSet = "";
> +        SystemCallFilter = "@system-service";
> +        LimitNOFILE = 65536;
> +        KillMode = "control-group";
> +        Restart = "on-failure";
> +      };
> +    };
> +  };

Can you add yourself to meta as maintainer?

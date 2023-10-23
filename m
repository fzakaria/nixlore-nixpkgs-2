From: "leoluk" <leoluk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Mon, 23 Oct 2023 22:10:49 +0000
Message-ID: <232490.rc1369313573@nixpkgs.nixlore.dev>
In-Reply-To: <232490.patch.c08fa67940eb@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev> <232490.patch.c08fa67940eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#discussion_r1369313573
X-GitHub-Login: leoluk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmeta.nix b/nixos/modules/services/networking/netmeta.nix
> @@ -0,0 +1,229 @@
> [...]
> +      helloworld = { image = ""; digest = ""; };
> +      risinfo = { image = ""; digest = ""; };
> +      goflow = { image = ""; digest = ""; };
> +      portmirror = { image = ""; digest = ""; };
> +      reconciler = { image = ""; digest = ""; };
> +      grafana = { image = ""; digest = ""; };
> +    };
> +  };

As far as I can tell, these aren't needed at all since no containers are involved?

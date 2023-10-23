From: "leoluk" <leoluk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Mon, 23 Oct 2023 22:11:27 +0000
Message-ID: <232490.rc1369313973@nixpkgs.nixlore.dev>
In-Reply-To: <232490.patch.c08fa67940eb@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev> <232490.patch.c08fa67940eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#discussion_r1369313973
X-GitHub-Login: leoluk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmeta.nix b/nixos/modules/services/networking/netmeta.nix
> @@ -0,0 +1,229 @@
> [...]
> +      sessionSecret = "<generate and paste secret here>";
> +
> +      publicHostname = "flowmon.example.com";
> +
> +      letsencryptMode = "staging"; # change to "production" later
> +      letsencryptAccountMail = "letsencrypt@example.com";
> +    } // cfg.settings;
> +  };

Same here - most of this config seems unused in this deployment scenario.

From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pict-rs: add module + package fixes
Date: Wed, 29 Sep 2021 12:39:03 +0000
Message-ID: <139868.rc718468181@nixpkgs.nixlore.dev>
In-Reply-To: <139868.patch.737c2e6367de@nixpkgs.nixlore.dev>
References: <139868@nixpkgs.nixlore.dev> <139868.patch.737c2e6367de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139868#discussion_r718468181
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pict-rs.nix b/nixos/modules/services/web-apps/pict-rs.nix
> @@ -0,0 +1,45 @@
> [...]
> +      type = types.port;
> +      default = 8080;
> +      description = ''
> +        The port which to bind the service to.
> +      '';
> +    };
> +  };
> +  config = lib.mkIf cfg.enable {

Even more bonus points of this gets a NixOS test. I think a test would be helpful.

From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-autoconfig: init module
Date: Thu, 04 Aug 2022 15:22:04 +0000
Message-ID: <184973.rc937925597@nixpkgs.nixlore.dev>
In-Reply-To: <184973.patch.2e1d8befa748@nixpkgs.nixlore.dev>
References: <184973@nixpkgs.nixlore.dev> <184973.patch.2e1d8befa748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184973#discussion_r937925597
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-autoconfig.nix b/nixos/modules/services/networking/go-autoconfig.nix
> @@ -0,0 +1,98 @@
> [...]
> +    imap:
> +      server: ${cfg.imap.server}
> +      port: ${cfg.imap.port}
> +
> +    smtp:
> +      server: ${cfg.smtp.server}
> +      port: ${cfg.smtp.port}
> +  '';

is this yaml? if so, `pkgs.formats.yaml` would be better (and would allow adding an RFC42 `settings` option)

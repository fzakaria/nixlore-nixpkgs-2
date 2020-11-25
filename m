From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Wed, 25 Nov 2020 14:27:38 +0000
Message-ID: <93659.rc530413274@nixpkgs.nixlore.dev>
In-Reply-To: <93659.patch.b20d50047f44@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.patch.b20d50047f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r530413274
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/gnupg.nix b/nixos/modules/security/gnupg.nix
> @@ -0,0 +1,266 @@
> [...]
> +          '';
> +        };
> +        service = lib.mkOption {
> +          type = types.str;
> +          default = "secret-" + escapeUnitName name + ".service";
> +          description = ''
> +            The name of the systemd service.
> +            Useful to put constraints like <literal>after</literal> or <literal>wants</wants>

Xml error

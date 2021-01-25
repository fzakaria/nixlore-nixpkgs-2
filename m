From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Mon, 25 Jan 2021 23:45:42 +0000
Message-ID: <109393.rc564118834@nixpkgs.nixlore.dev>
In-Reply-To: <109393.patch.c61c0cc04f46@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.patch.c61c0cc04f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r564118834
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee-clef.nix b/nixos/modules/services/networking/bee-clef.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +      data-dir = mkOption {
> +        type = types.nullOr types.str;
> +        default = "/var/lib/bee-clef";
> +        description = "Data dir for bee-clef.";
> +      };
> +
> +      password-file = mkOption {

The same as above... there are a large number of modules which have the concept of a password file and each one of them call this option `passwordFile`.

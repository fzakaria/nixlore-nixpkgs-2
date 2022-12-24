From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Sat, 24 Dec 2022 22:16:01 +0000
Message-ID: <207194.rc1056877748@nixpkgs.nixlore.dev>
In-Reply-To: <207194.rc1056808105@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.rc1056808105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1056877748
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
> @@ -0,0 +1,366 @@
> [...]
> +          example = "pgsql";
> +          default = "mysql";
> +          description = lib.mdDoc "Database engine to use.";
> +        };
> +
> +        host = mkOption {
> +          type = types.str;
> +          default = "127.0.0.1";

I'm not going to offer advanced database setup, Pixelfed is known to be compatible with MySQL and the other databases are basically hit or miss even if they are mentioned in the documentation.
If some contributor wants to do it, they can. I don't advise for until 1.x though.

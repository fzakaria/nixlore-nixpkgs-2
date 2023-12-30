From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Sat, 30 Dec 2023 18:34:38 +0000
Message-ID: <257733.rc1438679707@nixpkgs.nixlore.dev>
In-Reply-To: <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1438679707
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.nix b/nixos/modules/services/web-apps/tachidesk-server.nix
> @@ -0,0 +1,208 @@
> [...]
> +            type = types.str;
> +            description = mdDoc ''
> +              The username value that you have to provide when authenticating.
> +            '';
> +          };
> +
> +          passwordFile = mkOption {
> +            type = types.path;

question: should this have a default option (if there's no appropriate default, can the type be a union with null)?

ditto for `username`?

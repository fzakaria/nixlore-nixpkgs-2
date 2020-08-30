From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: Add option to tor service for package
Date: Sun, 30 Aug 2020 18:36:33 +0000
Message-ID: <96686.rc479801874@nixpkgs.nixlore.dev>
In-Reply-To: <96686.rc479799921@nixpkgs.nixlore.dev>
References: <96686@nixpkgs.nixlore.dev> <96686.rc479799921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96686#discussion_r479801874
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -123,6 +123,16 @@ in
>          '';
>        };
>  
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.tor;
> +        defaultText = "pkgx.tor";

Whoopsie, thanks for taking a look

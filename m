From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gns3-server: init
Date: Fri, 01 Sep 2023 22:22:15 +0000
Message-ID: <252790.rc1313590949@nixpkgs.nixlore.dev>
In-Reply-To: <252790@nixpkgs.nixlore.dev>
References: <252790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252790#discussion_r1313590949
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gns3.nix b/nixos/modules/services/networking/gns3.nix
> @@ -0,0 +1,261 @@
> [...]
> +        user = lib.mkOption {
> +          type = lib.types.nullOr lib.types.str;
> +          default = null;
> +          example = "gns3";
> +          description = lib.mdDoc ''Username used to access the GNS3 server.'';
> +        };
> +
> +        password = lib.mkOption {

Offering a passwordFile alternative is probably a 'must' here.

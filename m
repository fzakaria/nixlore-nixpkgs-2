From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Fri, 02 Jul 2021 12:40:11 +0000
Message-ID: <126531.rc662982745@nixpkgs.nixlore.dev>
In-Reply-To: <126531.rc662246676@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.rc662246676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r662982745
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -0,0 +1,150 @@
> [...]
> +    };
> +    package-frontend = mkOption {
> +      default = pkgs.vikunja-frontend;
> +      type = types.package;
> +      defaultText = "pkgs.vikunja-frontend";
> +      description = "vikunja-frontend derivation to use.";
> +    };
> +    stateDir = mkOption {

Okay, thanks for the hint, I removed the option

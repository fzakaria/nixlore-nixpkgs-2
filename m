From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ananicy: init at unstable-2021-11-05
Date: Wed, 10 Nov 2021 23:16:31 +0000
Message-ID: <144933.rc747059413@nixpkgs.nixlore.dev>
In-Reply-To: <144933.rc747058993@nixpkgs.nixlore.dev>
References: <144933@nixpkgs.nixlore.dev> <144933.rc747058993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144933#discussion_r747059413
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ananicy.nix b/nixos/modules/services/misc/ananicy.nix
> @@ -0,0 +1,107 @@
> [...]
> +        type = types.package;
> +        default = pkgs.ananicy;
> +        defaultText = literalExpression "pkgs.ananicy";
> +        example = literalExpression "pkgs.ananicy-cpp";
> +        description = ''
> +          Which ananicy package to use.
> +        '';
> +      };

We could still have `package` option, but use them as they're used in other modules (to allow the user to overwrite the package inside a module without needing to use other methods like overlays).

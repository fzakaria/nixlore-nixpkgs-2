From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ananicy: init at unstable-2021-11-05
Date: Wed, 10 Nov 2021 23:24:09 +0000
Message-ID: <144933.rc747062862@nixpkgs.nixlore.dev>
In-Reply-To: <144933.rc747058993@nixpkgs.nixlore.dev>
References: <144933@nixpkgs.nixlore.dev> <144933.rc747058993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144933#discussion_r747062862
X-GitHub-Login: Artturin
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

i would prefer to avoid adding additional options as the `package` already does what i want

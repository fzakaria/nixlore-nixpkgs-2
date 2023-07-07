From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Fri, 07 Jul 2023 14:45:38 +0000
Message-ID: <241528.rc1255939158@nixpkgs.nixlore.dev>
In-Reply-To: <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev> <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#discussion_r1255939158
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,111 @@
> [...]
> +      setting up the sourcing of the shell. Additionally enables nix-direnv
> +      integration. Note that you need to logout and login for this change to apply.
> +    '');
> +
> +    direnvrcExtra = lib.mkOption {
> +      type = lib.types.lines;
> +      default = "";
> +      example = lib.literalExpression ''

No need to add this, see https://nixos.org/manual/nixos/unstable/#sec-option-declarations
```suggestion
      example = ''
```

From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/starship: init
Date: Thu, 23 Dec 2021 20:37:38 +0000
Message-ID: <149423.rc774770209@nixpkgs.nixlore.dev>
In-Reply-To: <149423.patch.3f1ef8fe14ed@nixpkgs.nixlore.dev>
References: <149423@nixpkgs.nixlore.dev> <149423.patch.3f1ef8fe14ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149423#discussion_r774770209
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/starship.nix b/nixos/modules/programs/starship.nix
> @@ -0,0 +1,57 @@
> [...]
> +  options.programs.starship = {
> +    enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Enable the Starship shell prompt.
> +      '';
> +    };

```suggestion
    enable = mkEnableOption "Starship the shell prompt";
```
`Whether to enable` is automatically prefixed when using mkEnableOption and `.` is automatically added

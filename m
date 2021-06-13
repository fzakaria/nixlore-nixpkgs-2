From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add extraPackages option
Date: Sun, 13 Jun 2021 17:28:05 +0000
Message-ID: <126759.rc650554611@nixpkgs.nixlore.dev>
In-Reply-To: <126759.patch.22c0a27d7374@nixpkgs.nixlore.dev>
References: <126759@nixpkgs.nixlore.dev> <126759.patch.22c0a27d7374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126759#discussion_r650554611
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -555,6 +553,19 @@ in {
> [...]
> +          extraPackages = mkOption {
> +            type = with types; listOf package;
> +            default = [];
> +            defaultText = literalExample "[];";
> +            example = literalExample ''
> +              with pkgs; [
> +                btrfs-progs
> +              ]

Let's keep it short.
```suggestion
              with pkgs; [ btrfs-progs ]
```

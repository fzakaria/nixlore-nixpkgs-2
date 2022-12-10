From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add option "patterns"
Date: Sat, 10 Dec 2022 14:56:09 +0000
Message-ID: <205479.rc1045095179@nixpkgs.nixlore.dev>
In-Reply-To: <205479.patch.cb4547a433df@nixpkgs.nixlore.dev>
References: <205479@nixpkgs.nixlore.dev> <205479.patch.cb4547a433df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205479#discussion_r1045095179
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -424,6 +429,21 @@ in {
> [...]
>  
> +          patterns = mkOption {
> +            type = with types; listOf str;
> +            description = lib.mdDoc ''
> +              Include/exclude paths matching the given patterns. The first
> +              matching patterns is used, so if an include pattern (prefix `+`)
> +              matches before an exclude pattern (prefix `-`), the file is
> +              backed up. See {command}`borg help patterns` for pattern syntax.

```suggestion
              backed up. See [{command}`borg help patterns`](https://borgbackup.readthedocs.io/en/stable/usage/help.html#borg-patterns) for pattern syntax.
```

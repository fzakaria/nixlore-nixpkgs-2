From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: Add rclone options
Date: Mon, 06 Jul 2020 06:51:54 +0000
Message-ID: <91424.rc450016667@nixpkgs.nixlore.dev>
In-Reply-To: <91424.patch.7dd656a037fa@nixpkgs.nixlore.dev>
References: <91424@nixpkgs.nixlore.dev> <91424.patch.7dd656a037fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91424#discussion_r450016667
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -31,6 +31,59 @@ in
> [...]
> +            option names, use the "config" name specified in the docs.
> +            For example, to set <literal>--b2-hard-delete</literal> for a B2
> +            remote, use <literal>hard_delete = "true"</literal> in the
> +            attribute set.
> +            Warning: Secrets set in here will be world-readable in the Nix
> +            store! Consider using the <literal>rcloneConfigFile</literal>
> +            option instead to specify secret values, which will take precedence
> +            over options set here.

How well does using a config file and using these options play together?

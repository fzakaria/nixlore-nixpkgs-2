From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysqlBackup: add types
Date: Sun, 31 Jan 2021 14:04:38 +0000
Message-ID: <111422.rc567431213@nixpkgs.nixlore.dev>
In-Reply-To: <111422.patch.b9d5ecf80b8e@nixpkgs.nixlore.dev>
References: <111422@nixpkgs.nixlore.dev> <111422.patch.b9d5ecf80b8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111422#discussion_r567431213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
> @@ -56,12 +57,14 @@ in
> [...]
> +        type = types.listOf types.str;
>          description = ''
>            List of database names to dump.
>          '';
>        };
>  
>        location = mkOption {
> +        type = types.str;

I think this should be types.path.

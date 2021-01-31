From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresqlBackup: add types
Date: Sun, 31 Jan 2021 14:05:51 +0000
Message-ID: <111427.rc567431394@nixpkgs.nixlore.dev>
In-Reply-To: <111427.patch.929bf6e678bc@nixpkgs.nixlore.dev>
References: <111427@nixpkgs.nixlore.dev> <111427.patch.929bf6e678bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111427#discussion_r567431394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/postgresql-backup.nix b/nixos/modules/services/backup/postgresql-backup.nix
> @@ -70,13 +71,15 @@ in {
> [...]
>          description = ''
>            List of database names to dump.
>          '';
>        };
>  
>        location = mkOption {
>          default = "/var/backup/postgresql";
> +        type = types.str;

I think this should be types.path.

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos postgresql-backup: add `compression` option
Date: Wed, 04 Aug 2021 13:09:46 +0000
Message-ID: <132593.rc682599736@nixpkgs.nixlore.dev>
In-Reply-To: <132593.patch.bcc7a902d585@nixpkgs.nixlore.dev>
References: <132593@nixpkgs.nixlore.dev> <132593.patch.bcc7a902d585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132593#discussion_r682599736
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/postgresql-backup.nix b/nixos/modules/services/backup/postgresql-backup.nix
> @@ -87,7 +102,7 @@ in {
>          default = "/var/backup/postgresql";
>          type = types.path;
>          description = ''
> -          Location to put the gzipped PostgreSQL database dumps.
> +          Location to put the compressed PostgreSQL database dumps.

```suggestion
          Directory path to put the PostgreSQL database dumps.
```

They don't have to be compressed anymore.

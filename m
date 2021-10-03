From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/borgbackup: Borgbackup retry
Date: Sun, 03 Oct 2021 07:44:38 +0000
Message-ID: <99196.rc720786382@nixpkgs.nixlore.dev>
In-Reply-To: <99196.patch.fd9d18520621@nixpkgs.nixlore.dev>
References: <99196@nixpkgs.nixlore.dev> <99196.patch.fd9d18520621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99196#discussion_r720786382
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -277,6 +289,40 @@ in {
> [...]
> +
> +          randomizedDelaySec = mkOption {
> +            type = types.str;
> +            default = "0";
> +            description = ''
> +              Backups are delayed by a uniformly random amount of time up to
> +              the value. Useful to stagger remote backups on a weak network
> +              connection.

maybe a reference to the used time format would be nice

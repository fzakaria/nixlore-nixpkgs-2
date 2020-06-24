From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs-replication: document expected lz4 on host system
Date: Wed, 24 Jun 2020 17:37:32 +0000
Message-ID: <91146.rc445060958@nixpkgs.nixlore.dev>
In-Reply-To: <91146.patch.a30294388cad@nixpkgs.nixlore.dev>
References: <91146@nixpkgs.nixlore.dev> <91146.patch.a30294388cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91146#discussion_r445060958
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/zfs-replication.nix b/nixos/modules/services/backup/zfs-replication.nix
> @@ -18,7 +18,7 @@ in {
>        };
>  
>        host = mkOption {
> -        description = "Remote host where snapshots should be sent.";
> +        description = "Remote host where snapshots should be sent. lz4 is expected to be installed on this host.";

"lz4" should be wrapped with `<literal>` here.

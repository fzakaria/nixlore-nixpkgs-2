From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perldevel: add throwing alias
Date: Sat, 09 Sep 2023 13:06:52 +0000
Message-ID: <254232.rc1320561099@nixpkgs.nixlore.dev>
In-Reply-To: <254232.patch.c8883bd0b785@nixpkgs.nixlore.dev>
References: <254232@nixpkgs.nixlore.dev> <254232.patch.c8883bd0b785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254232#discussion_r1320561099
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1305,6 +1305,8 @@ mapAliases ({
>    percona-server = percona-server56; # Added 2022-11-01
>    percona-server56 = throw "'percona-server56' has been dropped due to lack of maintenance, no upstream support and security issues"; # Added 2022-11-01
>    percona-xtrabackup_2_4 = throw "'percona-xtrabackup_2_4' has been renamed to/replaced by 'percona-xtrabackup'"; # Added 2022-12-23
> +  perldevel = throw "'perldevel' has been dropped due to lack up updates, use 'perl' instead";

```suggestion
  perldevel = throw "'perldevel' has been dropped due to lack of updates in nixpkgs, use 'perl' instead";
```
or maybe phrase it like "lack of maintainer time"

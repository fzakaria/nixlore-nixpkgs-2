From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 15.3.3 -> 15.4.0
Date: Thu, 22 Sep 2022 15:15:38 +0000
Message-ID: <192423.rc977785753@nixpkgs.nixlore.dev>
In-Reply-To: <192423.rc977719199@nixpkgs.nixlore.dev>
References: <192423@nixpkgs.nixlore.dev> <192423.rc977719199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192423#discussion_r977785753
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/update-pg.patch b/pkgs/applications/version-management/gitlab/update-pg.patch
> @@ -1,13 +1,13 @@
> [...]
> +@@ -1019,7 +1019,7 @@ GEM
>         tty-color (~> 0.5)
>       peek (1.1.0)
>         railties (>= 4.0.0)
>  -    pg (1.4.1)
>  +    pg (1.4.3)
> -     pg_query (2.1.3)
> +     pg_query (2.1.4)

> Did this fail to cleanly apply because of this line (pg_query)?

Exactly.

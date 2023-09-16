From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_16: init at 16.0
Date: Sat, 16 Sep 2023 16:19:30 +0000
Message-ID: <255446.rc1327979960@nixpkgs.nixlore.dev>
In-Reply-To: <255446.rc1327964648@nixpkgs.nixlore.dev>
References: <255446@nixpkgs.nixlore.dev> <255446.rc1327964648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255446#discussion_r1327979960
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/patches/disable-normalize_exec_path.patch b/pkgs/servers/sql/postgresql/patches/disable-normalize_exec_path.patch
> @@ -0,0 +1,12 @@
> +--- a/src/common/exec.c	2023-09-16 10:59:03
> ++++ b/src/common/exec.c	2023-09-16 11:00:45

Ooh, sorry, I missed the `_16` — fixed now.

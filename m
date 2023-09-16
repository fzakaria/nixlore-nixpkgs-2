From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_16: init at 16.0
Date: Sat, 16 Sep 2023 16:09:30 +0000
Message-ID: <255446.rc1327978786@nixpkgs.nixlore.dev>
In-Reply-To: <255446.rc1327964648@nixpkgs.nixlore.dev>
References: <255446@nixpkgs.nixlore.dev> <255446.rc1327964648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255446#discussion_r1327978786
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/patches/disable-normalize_exec_path.patch b/pkgs/servers/sql/postgresql/patches/disable-normalize_exec_path.patch
> @@ -0,0 +1,12 @@
> +--- a/src/common/exec.c	2023-09-16 10:59:03
> ++++ b/src/common/exec.c	2023-09-16 11:00:45

I think the commit message should be `postgresql_16: init at 16.0` (with the suffix `_16`). It allows Ofborg to build and test the package.

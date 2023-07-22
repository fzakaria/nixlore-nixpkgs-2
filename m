From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pg=5Ftileserv:_1.0.9_=E2=86=92_1.0.10?=
Date: Sat, 22 Jul 2023 18:57:25 +0000
Message-ID: <244725.rc1271332291@nixpkgs.nixlore.dev>
In-Reply-To: <244725@nixpkgs.nixlore.dev>
References: <244725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244725#discussion_r1271332291
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/geospatial/pg_tileserv/fix-go-version-error.patch b/pkgs/servers/geospatial/pg_tileserv/fix-go-version-error.patch
> @@ -0,0 +1,61 @@
> [...]
> +index 8ee3eec..dadae0d 100644
> +--- i/go.mod
> ++++ w/go.mod
> +@@ -1,6 +1,6 @@
> + module github.com/CrunchyData/pg_tileserv
> + 
> +-go 1.15
> ++go 1.17

Would you mind trying to upstream this?

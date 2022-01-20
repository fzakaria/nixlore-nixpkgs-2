From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goredo: init at 1.21.0
Date: Thu, 20 Jan 2022 00:38:19 +0000
Message-ID: <141769.rc788258966@nixpkgs.nixlore.dev>
In-Reply-To: <141769.rc776255332@nixpkgs.nixlore.dev>
References: <141769@nixpkgs.nixlore.dev> <141769.rc776255332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141769#discussion_r788258966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/goredo/fix-tests.diff b/pkgs/development/tools/build-managers/goredo/fix-tests.diff
> @@ -0,0 +1,36 @@
> [...]
> +diff -ur goredo-1.4.1/t/redo-sh.tests/clean.do goredo-1.4.1.new/t/redo-sh.tests/clean.do
> +--- goredo-1.4.1/t/redo-sh.tests/clean.do	2021-04-29 14:03:11.000000000 +0200
> ++++ goredo-1.4.1.new/t/redo-sh.tests/clean.do	2021-05-10 15:02:41.607562802 +0200
> +@@ -1,4 +1,4 @@
> + for f in * ; do
> +     [ -d $f ] || continue
> +-    find $f ! -name test -delete
> ++    find $f ! -name test -delete || true

Do you have the sandbox deactivated? It shouldn't matter if you build it the first or 100th try.

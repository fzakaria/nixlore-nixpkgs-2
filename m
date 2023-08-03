From: "max-amb" <max-amb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nwg-look: init at v0.2.4
Date: Thu, 03 Aug 2023 12:49:06 +0000
Message-ID: <246601.rc1283155693@nixpkgs.nixlore.dev>
In-Reply-To: <246601.rc1282935995@nixpkgs.nixlore.dev>
References: <246601@nixpkgs.nixlore.dev> <246601.rc1282935995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246601#discussion_r1283155693
X-GitHub-Login: max-amb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-look/fix-paths.patch b/pkgs/applications/misc/nwg-look/fix-paths.patch
> @@ -0,0 +1,35 @@
> [...]
> +--- a/tools.go
> ++++ b/tools.go
> +@@ -1034,7 +1034,7 @@ func getDataDirs() []string {
> + 	if os.Getenv("XDG_DATA_DIRS") != "" {
> + 		xdgDataDirs = os.Getenv("XDG_DATA_DIRS")
> + 	} else {
> +-		xdgDataDirs = "/usr/local/share/:/usr/share/"
> ++		xdgDataDirs = "@out@/local/share/:@out@/share/"

Sorry I just really cannot get it to work.

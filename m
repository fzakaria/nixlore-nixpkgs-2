From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spaceFM: Avoid segfault when running under Wayland
Date: Wed, 10 Feb 2021 12:42:13 +0000
Message-ID: <112520.rc573696197@nixpkgs.nixlore.dev>
In-Reply-To: <112520.rc573694514@nixpkgs.nixlore.dev>
References: <112520@nixpkgs.nixlore.dev> <112520.rc573694514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112520#discussion_r573696197
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/spacefm/x11-only.patch b/pkgs/applications/misc/spacefm/x11-only.patch
> @@ -0,0 +1,10 @@
> +--- a/src/main.c	2021-02-09 13:54:32.847364236 +0100
> ++++ b/src/main.c	2021-02-09 10:41:51.541203271 +0100
> +@@ -1350,6 +1351,7 @@
> +                 vfs_file_monitor_clean();
> +                 return 1;
> +             }
> ++            gdk_set_allowed_backends("x11");

There has been no activity in this project for years, with still a number of open PRs. I guess that would only be a waste of time.

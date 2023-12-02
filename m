From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncterm: Cherry-pick upstream fixes for `pthread_yield` errors
Date: Sat, 02 Dec 2023 14:37:44 +0000
Message-ID: <254739.rc1412809060@nixpkgs.nixlore.dev>
In-Reply-To: <254739.rc1412798436@nixpkgs.nixlore.dev>
References: <254739@nixpkgs.nixlore.dev> <254739.rc1412798436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254739#discussion_r1412809060
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/syncterm/0002-use-sched-yield-53264f2b.patch b/pkgs/applications/terminal-emulators/syncterm/0002-use-sched-yield-53264f2b.patch
> @@ -0,0 +1,38 @@
> [...]
> +index 0000000000000000000000000000000000000000..8cdfc8eafd3fd85f39bf0f8b519f25a31078fee4
> +--- /dev/null
> ++++ b/3rdp/build/cl-linux-yield.patch
> +@@ -0,0 +1,11 @@
> ++--- old/thread.h	2021-10-19 12:34:08.766649958 -0700
> +++++ kernel/thread.h	2021-10-19 12:34:43.794072316 -0700
> ++@@ -3005,7 +3005,7 @@
> ++   #endif /* Slowaris 5.7 / 7.x or newer */

Not me, it's in the upstream file :sweat_smile:

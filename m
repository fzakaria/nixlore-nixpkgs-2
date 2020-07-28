From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] busybox: Add a default udhcpc dispatcher script
Date: Tue, 28 Jul 2020 22:28:22 +0000
Message-ID: <92581.rc461929241@nixpkgs.nixlore.dev>
In-Reply-To: <92581.rc461882190@nixpkgs.nixlore.dev>
References: <92581@nixpkgs.nixlore.dev> <92581.rc461882190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92581#discussion_r461929241
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.script b/pkgs/os-specific/linux/busybox/default.script
> @@ -0,0 +1,66 @@
> +#!@bash@/bin/sh

I've updated the PR to get the script from a debian tarball instead. The newer version needs fewer patches as well.

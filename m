From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add musl patches
Date: Mon, 18 Oct 2021 13:02:14 +0000
Message-ID: <141980.rc730898250@nixpkgs.nixlore.dev>
In-Reply-To: <141980.rc730813565@nixpkgs.nixlore.dev>
References: <141980@nixpkgs.nixlore.dev> <141980.rc730813565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141980#discussion_r730898250
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/musl.diff b/pkgs/os-specific/linux/systemd/musl.diff
> @@ -0,0 +1,12 @@
> [...]
> +index ef3527e..cc1ba23 100644
> +--- a/src/shared/mount-setup.c
> ++++ b/src/shared/mount-setup.c
> +@@ -32,6 +32,7 @@
> + #include "strv.h"
> + #include "user-util.h"
> + #include "virt.h"
> ++#include "missing_type.h"

Or ideally, `fetchpatch`?

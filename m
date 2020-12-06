From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix pc files
Date: Sun, 06 Dec 2020 10:42:32 +0000
Message-ID: <106044.rc537010852@nixpkgs.nixlore.dev>
In-Reply-To: <106044.patch.74f96a5eb374@nixpkgs.nixlore.dev>
References: <106044@nixpkgs.nixlore.dev> <106044.patch.74f96a5eb374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106044#discussion_r537010852
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0019-Revert-pkg-config-prefix-is-not-really-configurable-.patch b/pkgs/os-specific/linux/systemd/0019-Revert-pkg-config-prefix-is-not-really-configurable-.patch
> @@ -0,0 +1,72 @@
> [...]
> +Date: Sun, 6 Dec 2020 08:34:19 +0100
> +Subject: [PATCH 19/19] Revert "pkg-config: prefix is not really configurable,
> + don't pretend it was"
> +MIME-Version: 1.0
> +Content-Type: text/plain; charset=UTF-8
> +Content-Transfer-Encoding: 8bit
> +
> +This reverts commit 6e65df89c348242dbd10036abc7dd5e8181cf733.

I'd appreciate if we could add at least the context from our issue here, so we can still reason about this in some weeks ;-)

Also, we should open an upstream issue and link to it (or even a PR with a commit message suitable for upstream), and link to it.

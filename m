From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Do not merge] autoconfCache: new hook
Date: Wed, 11 May 2022 14:29:33 +0000
Message-ID: <172395.rc870378906@nixpkgs.nixlore.dev>
In-Reply-To: <172395.patch.34ca5d865163@nixpkgs.nixlore.dev>
References: <172395@nixpkgs.nixlore.dev> <172395.patch.34ca5d865163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172395#discussion_r870378906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/autoconf-cache/src/configure.ac b/pkgs/build-support/autoconf-cache/src/configure.ac
> @@ -0,0 +1,136 @@
> [...]
> +dnl implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
> +
> +AC_INIT([Autoconf Cache], [current])
> +
> +dnl Must come before AM_INIT_AUTOMAKE.
> +AC_CONFIG_AUX_DIR([build-aux])
> +AM_INIT_AUTOMAKE([1.11.1 readme-alpha subdir-objects foreign])
> +AC_PREREQ([2.64])

Do these version numbers need to match the ones in nixpkgs?

From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Do not merge] autoconfCache: new hook
Date: Wed, 11 May 2022 15:03:10 +0000
Message-ID: <172395.rc870430379@nixpkgs.nixlore.dev>
In-Reply-To: <172395.rc870378906@nixpkgs.nixlore.dev>
References: <172395@nixpkgs.nixlore.dev> <172395.rc870378906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172395#discussion_r870430379
X-GitHub-Login: KAction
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

Maybe I can skip some of them, I'll look.

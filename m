From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linux_xanmod: update and drop obsolete
Date: Mon, 31 Oct 2022 20:34:12 +0000
Message-ID: <198818.rc1009846995@nixpkgs.nixlore.dev>
In-Reply-To: <198818.rc1009771690@nixpkgs.nixlore.dev>
References: <198818@nixpkgs.nixlore.dev> <198818.rc1009771690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198818#discussion_r1009846995
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -3,28 +3,15 @@
> [...]
> -    variant = "next";
> -  };
> -
> -  ttVariant = {
> -    version = "5.15.54";
> -    suffix = "xanmod1-tt";
> -    hash = "sha256-4ck9PAFuIt/TxA/U+moGlVfCudJnzSuAw7ooFG3OJis=";
> -    variant = "tt";

I only see 3 on the website, MAIN, RT (we don't have this), and LTS, and updates have stalled for it so I assume it's dropped.

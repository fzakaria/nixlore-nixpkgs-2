From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msmtp: 1.8.20 -> 1.8.22
Date: Tue, 16 Aug 2022 05:28:25 +0000
Message-ID: <186221.rc946350364@nixpkgs.nixlore.dev>
In-Reply-To: <186221.rc945625861@nixpkgs.nixlore.dev>
References: <186221@nixpkgs.nixlore.dev> <186221.rc945625861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186221#discussion_r946350364
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/msmtp/paths.patch b/pkgs/applications/networking/msmtp/paths.patch
> @@ -1,55 +1,59 @@
> +commit 35cab741af069571cf4c55e0ce1ae96617d5778c
> +Author: Peter Hoeg <peter@hoeg.com>
> +Date:   Fri Aug 12 10:52:22 2022 +0800
> +
> +    nixify
> +

Nope, I did not. A consequence of using `git show` rather than `git diff`. Fixed.

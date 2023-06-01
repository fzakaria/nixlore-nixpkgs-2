From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 01 Jun 2023 06:24:03 +0000
Message-ID: <222981.rc1212642174@nixpkgs.nixlore.dev>
In-Reply-To: <222981.rc1210210507@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.rc1210210507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1212642174
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
> @@ -0,0 +1,206 @@
> [...]
> +```nix
> +./non-existent
> +```
> +```
> +error: lib.fileset.trace: Expected second argument "/home/user/my/project/non-existent" to be a path that exists, but it doesn't.
> +```
> +
> +File sets can be composed using the functions [`union`](#function-library-lib.fileset.union) (and the list-based equivalent [`unions`](#function-library-lib.fileset.unions)), [`intersect`](#function-library-lib.fileset.intersect) (and the list-based equivalent [`intersects`](#function-library-lib.fileset.intersects)) and [`difference`](#function-library-lib.fileset.difference), the most useful of which are [`unions`](#function-library-lib.fileset.unions) and [`difference`](#function-library-lib.fileset.difference):

I think it's good to have both ways for convenience, and the `s` for lists is not the worst. If we can come up with a more intuitive naming for non-Haskellers that would be great.

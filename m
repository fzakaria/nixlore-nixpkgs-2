From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Fri, 27 Oct 2023 18:24:24 +0000
Message-ID: <235230.rc1374912313@nixpkgs.nixlore.dev>
In-Reply-To: <235230.patch.a364aea0f38a@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev> <235230.patch.a364aea0f38a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#discussion_r1374912313
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/triples.nix b/lib/tests/triples.nix
> @@ -0,0 +1,157 @@
> [...]
> +# deliberately decided to diverge from it.
> +#
> +# We use `gnu-config` as our source of ground truth not because it
> +# is elegant (it isn't) or sensible (it isn't), but because it:
> +#
> +# 1. has an executable (i.e. unambiguous) specification
> +# 2. covers a superset of the systems on which nixpkgs could be useful
> +# 3. is *not* under nixpkgs' control (bickering/drama avoidance)

I don't think this point is worth retaining in the comment.

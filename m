From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Fri, 11 Aug 2023 19:30:54 +0000
Message-ID: <245623.rc1291710374@nixpkgs.nixlore.dev>
In-Reply-To: <245623.rc1283574463@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.rc1283574463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1291710374
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/README.md b/lib/fileset/README.md
> @@ -0,0 +1,58 @@
> [...]
> +
> +  # A tree representation of all included files
> +  _internalTree :: filesetTreeDir;
> +};
> +```
> +
> +## `filesetTree`: A directory entry value
> +

I'm now using more natural language to describe it without custom syntax: https://github.com/tweag/nixpkgs/blob/fileset.toSource/lib/fileset/README.md#internal-representation

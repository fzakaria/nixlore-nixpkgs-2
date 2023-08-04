From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Fri, 04 Aug 2023 21:26:36 +0000
Message-ID: <245623.rc1284859778@nixpkgs.nixlore.dev>
In-Reply-To: <245623.rc1283598536@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.rc1283598536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1284859778
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/README.md b/lib/fileset/README.md
> @@ -0,0 +1,58 @@
> [...]
> +
> +## File set data structure
> +
> +```
> +fileset :: {
> +  # Tag to indicate this value is a file set
> +  _type = "fileset";
> +

Now added in https://github.com/NixOS/nixpkgs/pull/245623/commits/1225bbbd37212b1490c856f338a5de152510e49a

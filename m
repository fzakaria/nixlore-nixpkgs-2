From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Thu, 24 Aug 2023 08:11:11 +0000
Message-ID: <245623.rc1303966628@nixpkgs.nixlore.dev>
In-Reply-To: <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1303966628
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/README.md b/lib/fileset/README.md
> @@ -0,0 +1,174 @@
> [...]
> +- Safe:
> +  Throw early and good errors when mistakes are detected.
> +- Lazy:
> +  Only evaluate values when necessary.
> +
> +Non-goals are:
> +- Efficient:
> +  If the abstraction proves itself worthwhile but too slow, it can be still be optimized further

```suggestion
  If the abstraction proves itself worthwhile but too slow, it can be still be optimized further.
```

From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Thu, 24 Aug 2023 09:02:13 +0000
Message-ID: <245623.rc1304028393@nixpkgs.nixlore.dev>
In-Reply-To: <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1304028393
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/README.md b/lib/fileset/README.md
> @@ -0,0 +1,174 @@
> [...]
> +### Internal structure
> +
> +The representation of the file set data type is internal and can be changed over time.
> +
> +Arguments:
> +- (+) The point of this library is to provide high-level functions, users don't need to be concerned with how it's implemented
> +- (+) It allows adjustments to the representation, which is especially useful in the early days of the library.
> +- (+) It still allows the representation to be stabilized later if necessary and it has proven itself

```suggestion
- (+) It still allows the representation to be stabilized later if necessary and if it has proven itself
```

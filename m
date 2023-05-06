From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Sat, 06 May 2023 10:37:26 +0000
Message-ID: <222981.rc1186678111@nixpkgs.nixlore.dev>
In-Reply-To: <222981.rc1174590516@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.rc1174590516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1186678111
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
> @@ -0,0 +1,130 @@
> [...]
> +        ])
> +      );
> +
> +  sourceRoot = ./.;
> +}
> +```
> +
> +To see everything you can do with file sets, check out the [reference documentation](#sec-functions-library-fileset).

While all text can be learned from, this is not a "learning experience", certainly not according to [diataxis](https://diataxis.fr/tutorials/). And I think that's fine. File sets aren't just functions; the type needs reference documentation too, and it's a good place for a basic introduction to the concept.

> In general, tutorials are the weakest part of documentation, the most misunderstood and the most difficult to do well. Most software projects have poor - or non-existent - tutorials.

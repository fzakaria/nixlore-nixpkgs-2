From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] DocBook -> CommonMark
Date: Wed, 16 Dec 2020 21:36:05 +0000
Message-ID: <106845.rc544639929@nixpkgs.nixlore.dev>
In-Reply-To: <106845.patch.59f9db8b090c@nixpkgs.nixlore.dev>
References: <106845@nixpkgs.nixlore.dev> <106845.patch.59f9db8b090c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106845#discussion_r544639929
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -0,0 +1,52 @@
> [...]
> +
> +This works just like `runCommand`. The only difference is that it also provides a C compiler in `buildCommand`'s environment. To minimize your dependencies, you should only use this if you are sure you will need a C compiler as part of running your command.
> +
> +## `runCommandLocal` {#trivial-builder-runCommandLocal}
> +
> +Variant of `runCommand` that forces the derivation to be built locally, it is not substituted. This is intended for very cheap commands (<1s execution time). It saves on the network roundrip and can speed up a build.
> +
> +::: {note}

The period is important when using the brackets variant since `.note` is syntactic sugar for `class=note`.

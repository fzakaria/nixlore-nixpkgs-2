From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] DocBook -> CommonMark
Date: Mon, 14 Dec 2020 20:40:57 +0000
Message-ID: <106845.rc542759269@nixpkgs.nixlore.dev>
In-Reply-To: <106845.rc542266841@nixpkgs.nixlore.dev>
References: <106845@nixpkgs.nixlore.dev> <106845.rc542266841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106845#discussion_r542759269
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.section.md b/doc/builders/trivial-builders.section.md
> @@ -0,0 +1,48 @@
> [...]
> +
> +- `runCommandCC` {#trivial-builder-runCommandCC}
> +        This works just like `runCommand`. The only difference is that it also provides a C compiler in `buildCommand`'s environment. To minimize your dependencies, you should only use this if you are sure you will need a C compiler as part of running your command.
> +
> +- `runCommandLocal` {#trivial-builder-runCommandLocal}
> +        Variant of `runCommand` that forces the derivation to be built locally, it is not substituted. This is intended for very cheap commands (&lt;1s execution time). It saves on the network roundrip and can speed up a build.
> +
> +        <note>

Something like that, @jtojnar ?

```markdown
::: note
note written here
:::
```

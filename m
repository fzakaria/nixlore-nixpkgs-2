From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapJavaJar: init
Date: Thu, 04 Aug 2022 19:13:30 +0000
Message-ID: <185147.rc938165970@nixpkgs.nixlore.dev>
In-Reply-To: <185147.patch.eca7f5a1dc2e@nixpkgs.nixlore.dev>
References: <185147@nixpkgs.nixlore.dev> <185147.patch.eca7f5a1dc2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185147#discussion_r938165970
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/java.section.md b/doc/languages-frameworks/java.section.md
> @@ -36,7 +36,23 @@ Private JARs should be installed in a location like
>  `$out/share/package-name`.
>  
>  If your Java package provides a program, you need to generate a wrapper
> -script to run it using a JRE. You can use `makeWrapper` for this:
> +script to run it using a JRE. A function named `wrapJavaJar` can be used
> +to do this automatically. Any attributes given will be passed to
> +`mkDerivation`. It also accepts the following optional attributes:

```suggestion
`mkDerivation`.

It accepts the following optional attributes:
```

A bit more whitespace helps with skimming and reading.

NB: I would prefer wrapping lines at sentence boundaries, as that helps with restructuring and makes diffs easier on the eye.

From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapJavaJar: init
Date: Thu, 04 Aug 2022 19:14:20 +0000
Message-ID: <185147.rc938166600@nixpkgs.nixlore.dev>
In-Reply-To: <185147.patch.eca7f5a1dc2e@nixpkgs.nixlore.dev>
References: <185147@nixpkgs.nixlore.dev> <185147.patch.eca7f5a1dc2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185147#discussion_r938166600
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/java.section.md b/doc/languages-frameworks/java.section.md
> @@ -36,7 +36,23 @@ Private JARs should be installed in a location like
> [...]
> +wrapJavaJar {
> +  name = "foo";
> +  src = fetchurl { ... };
> +}
> +```
> +
> +This will copy `src` to `share/java/foo.jar`, and a wrapper to it will
> +be created at `bin/foo`. You can also use `makeWrapper` to do it manually:

```suggestion
be created at `bin/foo`.

You can also use `makeWrapper` to achieve the same result manually:
```

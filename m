From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: specify that `longDescription` should be Markdown
Date: Mon, 29 Aug 2022 12:51:43 +0000
Message-ID: <188805.rc957284614@nixpkgs.nixlore.dev>
In-Reply-To: <188805.patch.2f88279ab948@nixpkgs.nixlore.dev>
References: <188805@nixpkgs.nixlore.dev> <188805.patch.2f88279ab948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188805#discussion_r957284614
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -80,7 +80,7 @@ Right: `"A library for decoding PNG images"`
>  
>  ### `longDescription` {#var-meta-longDescription}
>  
> -An arbitrarily long description of the package.
> +An arbitrarily long description of the package in Markdown format.

```suggestion
An arbitrarily long description of the package in [CommonMark](https://commonmark.org/) format.
```

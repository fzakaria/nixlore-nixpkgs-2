From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Tue, 04 Apr 2023 23:31:55 +0000
Message-ID: <217243.rc1157861783@nixpkgs.nixlore.dev>
In-Reply-To: <217243.patch.56a414180fdd@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev> <217243.patch.56a414180fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#discussion_r1157861783
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -362,6 +364,42 @@ Unless set to `false`, some build systems with good support for parallel buildin
>  
>  ### Special variables {#special-variables}
>  
> +#### `__cleanAttrs` {#var-__cleanAttrs}
> +
> +By default, `mkDerivation` will expose its arguments in the returned package attribute set. This is unnecessary and leads to some confusion and doubt.

```suggestion
By default, `mkDerivation` will expose its arguments in the returned package attribute set.
This is often unnecessary and may lead to confusion about what's relevant for consumers.
```

We should soften that a bit, because I don't see evidence for the originally definitive-sounding statement.

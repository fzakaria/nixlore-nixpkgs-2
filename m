From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add a simpler explanation of dependencies
Date: Wed, 08 Feb 2023 01:05:02 +0000
Message-ID: <213403.rc1099506433@nixpkgs.nixlore.dev>
In-Reply-To: <213403.patch.a89efdfbda29@nixpkgs.nixlore.dev>
References: <213403@nixpkgs.nixlore.dev> <213403.patch.a89efdfbda29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213403#discussion_r1099506433
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -116,6 +116,65 @@ On Linux, `stdenv` also includes the `patchelf` utility.
>  
>  ## Specifying dependencies {#ssec-stdenv-dependencies}
>  
> +Build systems often require more dependencies than just what `stdenv` provides. This section describes attributes accepted by `stdenv.mkDerivation` that can be used to make these dependencies available to the build system.
> +
> +### Simplified overview {#ssec-stdenv-dependencies-overview}
> +A full reference of the many kinds of dependencies needed to cover all possible cases is provided in the next section, but here is a simplified overview of the most common kinds. It should cover most derivations.

```suggestion
A full reference of the different kinds of dependencies is provided in the next section, but here is an overview of the most common ones.
It should cover most use cases.
```

We don't have to make it sound overly complex, even if it is, and should use a neutral tone in the reference manual. We're just stating facts.

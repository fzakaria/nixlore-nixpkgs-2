From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add a simpler explanation of dependencies
Date: Wed, 08 Feb 2023 01:01:57 +0000
Message-ID: <213403.rc1099503216@nixpkgs.nixlore.dev>
In-Reply-To: <213403.patch.a89efdfbda29@nixpkgs.nixlore.dev>
References: <213403@nixpkgs.nixlore.dev> <213403.patch.a89efdfbda29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213403#discussion_r1099503216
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

```suggestion
### Overview {#ssec-stdenv-dependencies-overview}

```

An overview is simplified by definition.

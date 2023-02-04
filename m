From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add a simpler explanation of dependencies
Date: Sat, 04 Feb 2023 00:50:02 +0000
Message-ID: <213403.rc1096417582@nixpkgs.nixlore.dev>
In-Reply-To: <213403.patch.a89efdfbda29@nixpkgs.nixlore.dev>
References: <213403@nixpkgs.nixlore.dev> <213403.patch.a89efdfbda29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213403#discussion_r1096417582
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -116,6 +116,66 @@ On Linux, `stdenv` also includes the `patchelf` utility.
>  
>  ## Specifying dependencies {#ssec-stdenv-dependencies}
>  
> +Build systems often require more dependencies than just what `stdenv` provide. This section describes attributes that `stdenv.mkDerivation` accepts and which can be used to make these dependencies available to the build system.
> +
> +### Simplified overview

Please add an anchor so that we have a stable reference we can link.

```suggestion
### Simplified overview {#ssec-stdenv-dependencies-overview}
```

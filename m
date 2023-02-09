From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add a simpler explanation of dependencies
Date: Thu, 09 Feb 2023 20:08:07 +0000
Message-ID: <213403.rc1101965473@nixpkgs.nixlore.dev>
In-Reply-To: <213403.rc1099507289@nixpkgs.nixlore.dev>
References: <213403@nixpkgs.nixlore.dev> <213403.rc1099507289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213403#discussion_r1101965473
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -116,6 +116,65 @@ On Linux, `stdenv` also includes the `patchelf` utility.
> [...]
>  ## Specifying dependencies {#ssec-stdenv-dependencies}
>  
> +Build systems often require more dependencies than just what `stdenv` provides. This section describes attributes accepted by `stdenv.mkDerivation` that can be used to make these dependencies available to the build system.
> +
> +### Simplified overview {#ssec-stdenv-dependencies-overview}
> +A full reference of the many kinds of dependencies needed to cover all possible cases is provided in the next section, but here is a simplified overview of the most common kinds. It should cover most derivations.
> +
> +Add dependencies to `nativeBuildInputs` if they are executed during the build:

I think "executed" is correct, because all these distinctions are for cross: only executable files differ by architecture and matter for cross. An image can be in whatever it does not really matter.

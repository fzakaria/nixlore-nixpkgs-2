From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] WIP: Add starting bits for OpenBSD cross compile
Date: Wed, 22 Feb 2023 17:27:51 +0000
Message-ID: <217707.rc1114693935@nixpkgs.nixlore.dev>
In-Reply-To: <217707.patch.918fb8197fe7@nixpkgs.nixlore.dev>
References: <217707@nixpkgs.nixlore.dev> <217707.patch.918fb8197fe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217707#discussion_r1114693935
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -318,6 +318,12 @@ rec {
>      useLLVM = true;
>    };
>  
> +  x86_64-openbsd = {
> +    config = "x86_64-unknown-openbsd";
> +    libc = "oblibc";
> +    useLLVM = true; # OpenBSD amd64 is build with llvm by default

build -> built

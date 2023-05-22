From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 22 May 2023 19:01:25 +0000
Message-ID: <217428.rc1200918970@nixpkgs.nixlore.dev>
In-Reply-To: <217428.rc1200851111@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.rc1200851111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1200918970
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -59,7 +59,7 @@ rec {
>  
>      isBSD          = { kernel = { families = { inherit (kernelFamilies) bsd; }; }; };
>      isDarwin       = { kernel = { families = { inherit (kernelFamilies) darwin; }; }; };
> -    isUnix         = [ isBSD isDarwin isLinux isSunOS isCygwin isRedox ];
> +    isUnix         = [ isBSD isDarwin isLinux isSunOS isCygwin isRedox isEmscripten ];

It is!

> It even emulates an entire [POSIX](https://en.wikipedia.org/wiki/POSIX) operating system, enabling programmers to use functions from the [C standard library](https://en.wikipedia.org/wiki/C_standard_library) (libc).

https://en.wikipedia.org/wiki/Emscripten

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_11: patch to recognize Genode platform triples
Date: Tue, 16 Feb 2021 10:56:06 +0000
Message-ID: <112990.rc576732224@nixpkgs.nixlore.dev>
In-Reply-To: <112990.rc575816171@nixpkgs.nixlore.dev>
References: <112990@nixpkgs.nixlore.dev> <112990.rc575816171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112990#discussion_r576732224
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/llvm-genode.patch b/pkgs/development/compilers/llvm/11/llvm-genode.patch
> @@ -0,0 +1,58 @@
> [...]
> +index 6bad18f19244..95459ca997c5 100644
> +--- a/include/llvm/ADT/Triple.h
> ++++ b/include/llvm/ADT/Triple.h
> +@@ -166,6 +166,7 @@ public:
> +     DragonFly,
> +     FreeBSD,
> +     Fuchsia,
> ++    Genode,

That I don't know, but generally we are using an older version of LLVM. Darwin, FreeBSD, and Linux are on 7, WASM on 8. 11 is used by Chromium, Emscripten, and Zig.

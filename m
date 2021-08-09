From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 2.0.10 -> 2.0.26
Date: Mon, 09 Aug 2021 09:19:41 +0000
Message-ID: <133217.rc685035955@nixpkgs.nixlore.dev>
In-Reply-To: <133217.patch.691464d1209f@nixpkgs.nixlore.dev>
References: <133217@nixpkgs.nixlore.dev> <133217.patch.691464d1209f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133217#discussion_r685035955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
> @@ -1,17 +1,17 @@
> [...]
>    pname = "emscripten";
> -  version = "2.0.10";
> +  version = "2.0.26";
>  
>    llvmEnv = symlinkJoin {
>      name = "emscripten-llvm-${version}";
> -    paths = with llvmPackages_11; [ clang-unwrapped lld llvm ];
> +    paths = with llvmPackages_13; [ clang-unwrapped clang-unwrapped.lib lld llvm ];

Maybe we should use llvmPackages and override it.

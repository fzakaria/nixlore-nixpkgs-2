From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Fri, 08 Dec 2023 00:28:53 +0000
Message-ID: <258614.rc1419796219@nixpkgs.nixlore.dev>
In-Reply-To: <258614.rc1419776146@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev> <258614.rc1419776146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#discussion_r1419796219
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/libcxxabi/default.nix b/pkgs/development/compilers/llvm/17/libcxxabi/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +    description = "Provides C++ standard library support";
> +    longDescription = ''
> +      libc++abi is a new implementation of low level support for a standard C++ library.
> +    '';
> +    # "All of the code in libc++abi is dual licensed under the MIT license and
> +    # the UIUC License (a BSD-like license)":
> +    license = with lib.licenses; [ mit ncsa ];
> +    maintainers = llvm_meta.maintainers ++ [ lib.maintainers.vlstill ];

Alright, I've added that in along with a comment explaining it and mentioning the issue.

From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LLVM: Move aliases to aliases.nix and switch to llvmPackages_latest
Date: Tue, 30 Mar 2021 15:11:27 +0000
Message-ID: <118076.rc604189701@nixpkgs.nixlore.dev>
In-Reply-To: <118076.rc604176164@nixpkgs.nixlore.dev>
References: <118076@nixpkgs.nixlore.dev> <118076.rc604176164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118076#discussion_r604189701
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12393,9 +12403,6 @@ in
>      inherit (llvmPackages_11) llvm clang-unwrapped;
>    };
>  
> -  libcxx = llvmPackages.libcxx;
> -  libcxxabi = llvmPackages.libcxxabi;

Yes, this is already the case (/ purpose of this PR).

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LLVM: Move aliases to aliases.nix and switch to llvmPackages_latest
Date: Tue, 30 Mar 2021 14:56:33 +0000
Message-ID: <118076.rc604176164@nixpkgs.nixlore.dev>
In-Reply-To: <118076.patch.db81ab3d7702@nixpkgs.nixlore.dev>
References: <118076@nixpkgs.nixlore.dev> <118076.patch.db81ab3d7702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118076#discussion_r604176164
X-GitHub-Login: SuperSandro2000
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

Those should be moved to aliases.nix

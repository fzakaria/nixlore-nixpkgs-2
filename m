From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Synchronize cross-stdenv LLVM input with pkgs.llvmPackages
Date: Sat, 26 Dec 2020 18:08:06 +0000
Message-ID: <107594.rc549016542@nixpkgs.nixlore.dev>
In-Reply-To: <107594.patch.ee74ca3aa678@nixpkgs.nixlore.dev>
References: <107594@nixpkgs.nixlore.dev> <107594.patch.ee74ca3aa678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107594#discussion_r549016542
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9865,7 +9865,7 @@ in
>    llvm_6  = llvmPackages_6.llvm;
>    llvm_5  = llvmPackages_5.llvm;
>  
> -  llvmPackages = recurseIntoAttrs llvmPackages_7;
> +  llvmPackages = recurseIntoAttrs llvmPackages_8;

Given that LLVM 11 is out, why are we so conservative here?

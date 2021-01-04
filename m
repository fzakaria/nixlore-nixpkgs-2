From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Synchronize cross-stdenv LLVM input with pkgs.llvmPackages
Date: Mon, 04 Jan 2021 04:47:52 +0000
Message-ID: <107594.rc551116356@nixpkgs.nixlore.dev>
In-Reply-To: <107594.rc549016542@nixpkgs.nixlore.dev>
References: <107594@nixpkgs.nixlore.dev> <107594.rc549016542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107594#discussion_r551116356
X-GitHub-Login: Ericson2314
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

Ask @NixOS/darwin-maintainers I would assume people try to bump this all the time and there are issues.

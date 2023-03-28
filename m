From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: 1.68.1 -> 1.68.2
Date: Tue, 28 Mar 2023 13:53:13 +0000
Message-ID: <223573.rc1150654311@nixpkgs.nixlore.dev>
In-Reply-To: <223573.patch.6d1ac5ecad4e@nixpkgs.nixlore.dev>
References: <223573@nixpkgs.nixlore.dev> <223573.patch.6d1ac5ecad4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223573#discussion_r1150654311
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_68.nix b/pkgs/development/compilers/rust/1_68.nix
> @@ -17,12 +17,11 @@
>  , makeRustPlatform
>  , llvmPackages_11
>  , llvmPackages_15, llvm_15
> -, fetchpatch

Could we move this to a separate commit?

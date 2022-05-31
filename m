From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "Add mingwW64-llvm cross-system.""
Date: Tue, 31 May 2022 10:14:29 +0000
Message-ID: <173498.rc885459372@nixpkgs.nixlore.dev>
In-Reply-To: <173498.patch.7ef3056a01be@nixpkgs.nixlore.dev>
References: <173498@nixpkgs.nixlore.dev> <173498.patch.7ef3056a01be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173498#discussion_r885459372
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
> @@ -23,6 +23,20 @@ stdenv.mkDerivation rec {
> [...]
> +    ./0006-Fix-strict-ansi-vs-posix.patch
> +    ./0007-fix-cr-for-awk-in-configure.all.patch
> +    ./0010-libtool-2.4.2-include-process-h.patch
> +    ./0011-Pick-up-clang_rt-static-archives-compiler-internal-l.patch
> +    ./0012-Prefer-response-files-over-linker-scripts-for-mingw-.patch
> +    ./0013-Allow-statically-linking-compiler-support-libraries-.patch
> +    ./0014-Support-llvm-objdump-f-output.patch
> +  ];

Can't say anything w.r.t. these patches. Maybe we can pester @aakropotkin about this?

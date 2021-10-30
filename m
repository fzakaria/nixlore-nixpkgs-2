From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: Disallow output changes in installCheck
Date: Sat, 30 Oct 2021 19:29:55 +0000
Message-ID: <143862.rc739689724@nixpkgs.nixlore.dev>
In-Reply-To: <143862.rc739689534@nixpkgs.nixlore.dev>
References: <143862@nixpkgs.nixlore.dev> <143862.rc739689534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143862#discussion_r739689724
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -21,6 +21,7 @@ with pkgs;
>    cc-wrapper-clang-9 = callPackage ./cc-wrapper { stdenv = llvmPackages_9.stdenv; };
>    cc-wrapper-libcxx-9 = callPackage ./cc-wrapper { stdenv = llvmPackages_9.libcxxStdenv; };
>    stdenv-inputs = callPackage ./stdenv-inputs { };
> +  stdenv = callPackage ./stdenv { };

Oops. Added.

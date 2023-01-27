From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Fri, 27 Jan 2023 20:10:26 +0000
Message-ID: <194634.rc1089385865@nixpkgs.nixlore.dev>
In-Reply-To: <194634.patch.386aba311517@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.patch.386aba311517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1089385865
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/libcxx/default.nix b/pkgs/development/compilers/llvm/15/libcxx/default.nix
> @@ -63,8 +66,8 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [

@wegank I think `buildInputs` in the above should [change to `cxxabi` too](https://github.com/NixOS/nixpkgs/pull/211230/files#diff-52490149132ec29e0b5e70244f01f064580405a4e15bafff8c71f22e8d2779c7R65)

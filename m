From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.llvm: 8 -> 10, fix bytecode linking
Date: Thu, 05 Aug 2021 16:36:02 +0000
Message-ID: <132799.rc683615181@nixpkgs.nixlore.dev>
In-Reply-To: <132799.rc683602379@nixpkgs.nixlore.dev>
References: <132799@nixpkgs.nixlore.dev> <132799.rc683602379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132799#discussion_r683615181
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/llvm/default.nix b/pkgs/development/ocaml-modules/llvm/default.nix
> @@ -12,12 +12,8 @@ stdenv.mkDerivation {
>    buildInputs = [ python ocaml findlib ctypes ];
>    propagatedBuildInputs = [ libllvm ];
>  
> -  patches = [ (fetchpatch {

done

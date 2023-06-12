From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codon: 0.15.5 -> 0.16.1
Date: Mon, 12 Jun 2023 16:01:43 +0000
Message-ID: <226125.rc1226893455@nixpkgs.nixlore.dev>
In-Reply-To: <226125.rc1226479897@nixpkgs.nixlore.dev>
References: <226125@nixpkgs.nixlore.dev> <226125.rc1226479897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226125#discussion_r1226893455
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/codon/default.nix b/pkgs/development/compilers/codon/default.nix
> @@ -117,21 +120,22 @@ stdenv.mkDerivation {
> [...]
>    passthru.updateScript = nix-update-script { };
>  
>    meta = {
>      description = "A high-performance, zero-overhead, extensible Python compiler using LLVM";
>      homepage = "https://docs.exaloop.io/codon";
>      maintainers = [ lib.maintainers.paveloom ];
> -    license = lib.licenses.bsl11;
> +    # license = lib.licenses.bsl11;

Oh, right, forgot to remove after testing (the license is unfree so it's easier to comment the line).

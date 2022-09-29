From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: do not remove regexp/syntax/make_perl_groups.pl
Date: Thu, 29 Sep 2022 21:36:16 +0000
Message-ID: <193493.rc984041853@nixpkgs.nixlore.dev>
In-Reply-To: <193493.patch.763a36ce41ad@nixpkgs.nixlore.dev>
References: <193493@nixpkgs.nixlore.dev> <193493.patch.763a36ce41ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193493#discussion_r984041853
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.18.nix b/pkgs/development/compilers/go/1.18.nix
> @@ -138,9 +138,6 @@ stdenv.mkDerivation rec {
>  
>    preInstall = ''
>      rm -r pkg/obj
> -    # Contains the wrong perl shebang when cross compiling,
> -    # since it is not used for anything we can deleted as well.
> -    rm src/regexp/syntax/make_perl_groups.pl

@Mic92 You added this in 79b94624686bdf43a0518d6be7d5ad0e0274c0d8, are you fine with dropping it?

From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sks: 1.1.6 -> unstable-2021-02-04; use ocaml 4.10
Date: Sat, 20 Mar 2021 15:43:44 +0000
Message-ID: <117032.rc598126224@nixpkgs.nixlore.dev>
In-Reply-To: <117032.rc598123507@nixpkgs.nixlore.dev>
References: <117032@nixpkgs.nixlore.dev> <117032.rc598123507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117032#discussion_r598126224
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sks/default.nix b/pkgs/servers/sks/default.nix
> @@ -24,6 +24,10 @@ stdenv.mkDerivation rec {
>      sed -i \
>        -e "s:^LIBDB=.*$:LIBDB=-ldb:g" \
>        Makefile.local
> +
> +    make cryptokit-1.7/README.txt

I'm currently debating with myself if we should maybe update to master, it has some compatibility fixes and even drops `camlp4` which is only available for <4.08

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] XA assembler
Date: Sun, 14 Mar 2021 17:36:08 +0000
Message-ID: <116137.rc593934975@nixpkgs.nixlore.dev>
In-Reply-To: <116137.rc593749125@nixpkgs.nixlore.dev>
References: <116137@nixpkgs.nixlore.dev> <116137.rc593749125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116137#discussion_r593934975
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/xa/dxa.nix b/pkgs/development/compilers/xa/dxa.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  dontConfigure = true;
> +
> +  postPatch = ''
> +    sed -i \
> +        -e 's/^CC = gcc/CC = cc/' \
> +        Makefile

YEP

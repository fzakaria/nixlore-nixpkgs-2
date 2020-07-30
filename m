From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-ident: switch to python3 interpreter
Date: Thu, 30 Jul 2020 11:54:15 +0000
Message-ID: <92912.rc462943224@nixpkgs.nixlore.dev>
In-Reply-To: <92912.rc462934113@nixpkgs.nixlore.dev>
References: <92912@nixpkgs.nixlore.dev> <92912.rc462934113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92912#discussion_r462943224
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssh-ident/default.nix b/pkgs/tools/networking/ssh-ident/default.nix
> @@ -10,12 +10,10 @@ stdenv.mkDerivation {
>      sha256 = "1jf19lz1gwn7cyp57j8d4zs5bq13iw3kw31m8nvr8h6sib2pf815";
>    };
>  
> -  buildInputs = [ makeWrapper ];
> +  buildInputs = [ python3 ];

looks like the patchShebang is doing the correct behavior

From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk: Merge passthrus
Date: Wed, 25 Nov 2020 13:56:29 +0000
Message-ID: <104883.rc530391571@nixpkgs.nixlore.dev>
In-Reply-To: <104883.patch.d7db3f4ccbad@nixpkgs.nixlore.dev>
References: <104883@nixpkgs.nixlore.dev> <104883.patch.d7db3f4ccbad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104883#discussion_r530391571
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/8.nix b/pkgs/development/compilers/openjdk/8.nix
> @@ -267,7 +267,7 @@ let
>      passthru = {
>        inherit architecture;
>        home = "${openjdk8}/lib/openjdk";
> -      inherit gtk2;
> +      gtk = gtk2;

This change assumes that `gtk2` and `gtk3` are interchangeable, which is not true.

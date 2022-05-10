From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc: fix static build
Date: Tue, 10 May 2022 23:49:10 +0000
Message-ID: <152020.rc869760603@nixpkgs.nixlore.dev>
In-Reply-To: <152020@nixpkgs.nixlore.dev>
References: <152020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152020#discussion_r869760603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -202,6 +202,7 @@ let
>        pkgsLLVM.stdenv = [ "x86_64-linux" "aarch64-linux" ];
>        pkgsMusl.stdenv = [ "x86_64-linux" "aarch64-linux" ];
>        pkgsStatic.stdenv = [ "x86_64-linux" "aarch64-linux" ];
> +      pkgsStatic.rc = [ "x86_64-linux" ];

I am not really sure how this file works and what should be added here or not. @jtojnar @jonringer can you answer that or know someone that knows that?

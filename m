From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interpreters/lua: replace sourceVersion with lib.versions
Date: Mon, 19 Dec 2022 15:57:16 +0000
Message-ID: <206807.rc1052373577@nixpkgs.nixlore.dev>
In-Reply-To: <206807.patch.b37488002700@nixpkgs.nixlore.dev>
References: <206807@nixpkgs.nixlore.dev> <206807.patch.b37488002700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206807#discussion_r1052373577
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/2.0.nix b/pkgs/development/interpreters/luajit/2.0.nix
> @@ -1,13 +1,17 @@
> [...]
> +{ self, callPackage, fetchFromGitHub, lib, passthruFun }:
> +
>  callPackage ./default.nix {
> -  sourceVersion = { major = "2"; minor = "0"; patch = "5"; };
> -  inherit self passthruFun;
>    version = "2.0.5-2022-09-13";
> -  rev = "46e62cd963a426e83a60f691dcbbeb742c7b3ba2";
> -  isStable = true;

eval fails because isStable was removed

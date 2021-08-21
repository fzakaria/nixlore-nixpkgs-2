From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: replace simple mkDerivation with runCommandLocal
Date: Sat, 21 Aug 2021 02:41:46 +0000
Message-ID: <134880.rc693291459@nixpkgs.nixlore.dev>
In-Reply-To: <134880.patch.317617e52869@nixpkgs.nixlore.dev>
References: <134880@nixpkgs.nixlore.dev> <134880.patch.317617e52869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134880#discussion_r693291459
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -1,6 +1,7 @@
>  { pkgs ? import <nixpkgs> {}
>  , nodejs ? pkgs.nodejs
>  , yarn ? pkgs.yarn
> +, runCommandLocal

`inherit (pkgs) runCommandLocal`?

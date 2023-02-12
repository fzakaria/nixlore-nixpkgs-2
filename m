From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Feb 2023 16:15:32 +0000
Message-ID: <209870.rc1103829688@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.96588eb3de55@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.96588eb3de55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1103829688
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/12/default.nix b/pkgs/development/compilers/gcc/12/default.nix
> @@ -342,4 +352,13 @@ stdenv.mkDerivation ({
>  }
>  
>  // optionalAttrs (enableMultilib) { dontMoveLib64 = true; }
> -)
> +))
> +(callPackage ../common/external-bootstrap.nix {

fyi
https://github.com/NixOS/nixpkgs/pull/215751
https://github.com/NixOS/nixpkgs/pull/215156

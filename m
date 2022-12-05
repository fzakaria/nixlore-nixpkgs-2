From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmdstan: unbreak on aarch64-linux
Date: Mon, 05 Dec 2022 02:09:29 +0000
Message-ID: <203381.rc1039085881@nixpkgs.nixlore.dev>
In-Reply-To: <203381.rc1034975028@nixpkgs.nixlore.dev>
References: <203381@nixpkgs.nixlore.dev> <203381.rc1034975028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203381#discussion_r1039085881
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cmdstan/default.nix b/pkgs/development/compilers/cmdstan/default.nix
> @@ -44,7 +58,6 @@ stdenv.mkDerivation rec {
>    preFixup = "rm -rf $(pwd)";

Now using `rm -rf stan`.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 22 May 2023 18:24:08 +0000
Message-ID: <217428.rc1200878004@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1200878004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/cc.nix b/pkgs/development/compilers/emscripten/cc.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +in stdenv.mkDerivation {
> +  pname = "${wasmArch}-emscripten-cc";
> +  version = emscripten.version;
> +
> +  preferLocalBuild = true;
> +
> +  passthru = {

passthru should be before meta

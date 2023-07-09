From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Sun, 09 Jul 2023 11:05:12 +0000
Message-ID: <217428.rc1257461127@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1257461127
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/bintools.nix b/pkgs/development/compilers/emscripten/bintools.nix
> @@ -0,0 +1,66 @@
> [...]
> +  version = emscripten.version;
> +
> +  preferLocalBuild = true;
> +
> +  passthru = {
> +    libc_bin = "";
> +    libc_dev = "";
> +    libc_lib = "";

`null` is better here.

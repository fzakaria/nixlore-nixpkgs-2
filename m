From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xdp-tools: init at 1.2.5
Date: Wed, 10 Aug 2022 04:42:51 +0000
Message-ID: <185559.rc942010790@nixpkgs.nixlore.dev>
In-Reply-To: <185559.patch.797d7c7b9e66@nixpkgs.nixlore.dev>
References: <185559@nixpkgs.nixlore.dev> <185559.patch.797d7c7b9e66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185559#discussion_r942010790
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xdp-tools/default.nix b/pkgs/tools/networking/xdp-tools/default.nix
> @@ -0,0 +1,63 @@
> +{ lib, stdenv, fetchFromGitHub, libbpf, elfutils, libelf, zlib, libpcap
> +, clang, llvm, gnumake, gcc, pkgconfig, m4, emacs-nox, wireshark-cli
> +}:
> +
> +let

Normally, `let in` is not used. You can write directly in the `stdenv.mkDerivation`. So `projectSha256` is not necessary either.

From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird-sequoia: init 91.4.1+1.2.1
Date: Wed, 05 Jan 2022 18:35:50 +0000
Message-ID: <153590.rc779050002@nixpkgs.nixlore.dev>
In-Reply-To: <153590.patch.27969e5cba37@nixpkgs.nixlore.dev>
References: <153590@nixpkgs.nixlore.dev> <153590.patch.27969e5cba37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153590#discussion_r779050002
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/octopus-librnp.nix b/pkgs/tools/security/sequoia/octopus-librnp.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, lib, rustPlatform, fetchFromGitLab, llvmPackages, pkg-config, openssl
> +, sqlite, nettle, cargo, rustc, capnproto }:

It's better to place args on a separate line each.

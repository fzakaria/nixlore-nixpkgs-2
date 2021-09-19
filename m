From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-diet: init at 1.2.2
Date: Sun, 19 Sep 2021 15:29:46 +0000
Message-ID: <138535.rc711761924@nixpkgs.nixlore.dev>
In-Reply-To: <138535.patch.cdea486e7a79@nixpkgs.nixlore.dev>
References: <138535@nixpkgs.nixlore.dev> <138535.patch.cdea486e7a79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138535#discussion_r711761924
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-diet/default.nix b/pkgs/development/tools/rust/cargo-diet/default.nix
> @@ -0,0 +1,23 @@
> +{ fetchFromGitHub, lib, rustPlatform }:

> Arguments should be listed in the order they are used, with the exception of lib, which always goes first.

https://nixos.org/manual/nixpkgs/unstable/#sec-syntax

From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-shana: init at 0.3.9
Date: Tue, 27 Feb 2024 08:40:58 +0000
Message-ID: <253387.rc1503841737@nixpkgs.nixlore.dev>
In-Reply-To: <253387@nixpkgs.nixlore.dev>
References: <253387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253387#discussion_r1503841737
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal-shana/default.nix b/pkgs/development/libraries/xdg-desktop-portal-shana/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, rustc
> +, git
> +, ninja
> +, cargo
> +, xdg-desktop-portal
> +}:
> +
> +stdenv.mkDerivation rec {

Since it is a rust package, maybe it makes sense to use `rustPlatform.buildRustPackage`? See https://nixos.org/manual/nixpkgs/stable/#rust

From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cringify: init at 1.1
Date: Sat, 19 Aug 2023 15:23:15 +0000
Message-ID: <250196.rc1299211224@nixpkgs.nixlore.dev>
In-Reply-To: <250196.patch.bbf6d7f2448a@nixpkgs.nixlore.dev>
References: <250196@nixpkgs.nixlore.dev> <250196.patch.bbf6d7f2448a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250196#discussion_r1299211224
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/cringify/default.nix b/pkgs/tools/text/cringify/default.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "cringify";
> +  version = "1.1";

It's a bit confusing with the version of this package. In the `cargo.toml` and `cargo.lock` files it's version is listed as 0.1.1 (not 1.1), while when calling `cringify -V` it tells me it's version is 0.1.0.
Either way, 1.1 seems to not be the correct version.

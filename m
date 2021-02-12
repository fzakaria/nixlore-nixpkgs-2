From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maturin: replace name by pname
Date: Fri, 12 Feb 2021 09:55:22 +0000
Message-ID: <112775.rc575105592@nixpkgs.nixlore.dev>
In-Reply-To: <112775.rc574627601@nixpkgs.nixlore.dev>
References: <112775@nixpkgs.nixlore.dev> <112775.rc574627601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112775#discussion_r575105592
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/maturin/default.nix b/pkgs/development/tools/rust/maturin/default.nix
> @@ -4,7 +4,7 @@
>  let
>    inherit (darwin.apple_sdk.frameworks) Security;

Fixed. Also reformatted the derivation with `nixpkgs-fmt` and removed the `gmp` and `openssl` buildInputs, which are not used anymore.

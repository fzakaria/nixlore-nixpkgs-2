From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-cross: 0.2.1 -> 0.2.4
Date: Fri, 15 Jul 2022 04:35:52 +0000
Message-ID: <181490.rc921803317@nixpkgs.nixlore.dev>
In-Reply-To: <181490.patch.bc16c2724862@nixpkgs.nixlore.dev>
References: <181490@nixpkgs.nixlore.dev> <181490.patch.bc16c2724862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181490#discussion_r921803317
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-cross/default.nix b/pkgs/development/tools/rust/cargo-cross/default.nix
> @@ -7,21 +7,22 @@
> [...]
> +  cargoSha256 = "sha256-bdcdlnNr4CdkIJNoo8tb4ohVDmAcKIOP0nRr6BM+EPw=";
>  
> +  # Fixes https://github.com/cross-rs/cross/issues/943
>    cargoPatches = [
>      (fetchpatch {
> -      url = "https://github.com/rust-embedded/cross/commit/e86ad2e5a55218395df7eaaf91900e22b809083c.patch";
> -      sha256 = "1zrcj5fm3irmlrfkgb65kp2pjkry0rg5nn9pwsk9p0i6dpapjc7k";
> +      url = "https://github.com/cross-rs/cross/commit/d639578881d21d28d91d155722201cc53b00c5e7.patch";

Should also update the owner in `fetchFromGitHub` to `cross-rs` so that it doesn't redirect.

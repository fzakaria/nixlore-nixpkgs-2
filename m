From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: python3.pkgs.maturin: PEP 517 build backend
Date: Mon, 26 Oct 2020 15:01:47 +0000
Message-ID: <101771.rc512029397@nixpkgs.nixlore.dev>
In-Reply-To: <101771.patch.7cf2ebb810fa@nixpkgs.nixlore.dev>
References: <101771@nixpkgs.nixlore.dev> <101771.patch.7cf2ebb810fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101771#discussion_r512029397
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/maturin/default.nix b/pkgs/development/tools/rust/maturin/default.nix
> @@ -25,6 +25,10 @@ in rustPlatform.buildRustPackage rec {
>    # Requires network access, fails in sandbox.
>    doCheck = false;
>  
> +  passthru = {

This would not be necessary if we would not propagate rustc/cargo.

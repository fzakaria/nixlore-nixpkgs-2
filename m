From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iay: init at 0.4.0
Date: Mon, 12 Dec 2022 10:23:24 +0000
Message-ID: <204936.rc1045643740@nixpkgs.nixlore.dev>
In-Reply-To: <204936.rc1045616710@nixpkgs.nixlore.dev>
References: <204936@nixpkgs.nixlore.dev> <204936.rc1045616710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204936#discussion_r1045643740
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/iay/default.nix b/pkgs/tools/misc/iay/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, darwin
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "iay";
> +  version = "0.4.0";
> +
> +  src = fetchCrate {

Thank you for reviewing!

So, should fetchCrate be avoided if the repository has Cargo.lock? This is the first time I package a Rust program and https://nixos.org/manual/nixpkgs/stable/#rust does not mention whether fetchCrate is discouraged or not. Would you point out guidelines, if you are aware of any?

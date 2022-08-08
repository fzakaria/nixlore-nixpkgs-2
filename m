From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-llvm-cov: init at 0.4.13
Date: Mon, 08 Aug 2022 05:58:26 +0000
Message-ID: <185183.rc939848921@nixpkgs.nixlore.dev>
In-Reply-To: <185183.patch.9caa413254bc@nixpkgs.nixlore.dev>
References: <185183@nixpkgs.nixlore.dev> <185183.patch.9caa413254bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185183#discussion_r939848921
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14194,6 +14194,7 @@ with pkgs;
>    cargo-graph = callPackage ../development/tools/rust/cargo-graph { };
>    cargo-license = callPackage ../development/tools/rust/cargo-license { };
>    cargo-llvm-lines = callPackage ../development/tools/rust/cargo-llvm-lines { };
> +  cargo-llvm-cov = callPackage ../development/tools/rust/cargo-llvm-cov { };

Nit: can you swap these so they're properly sorted?

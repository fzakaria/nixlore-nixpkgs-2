From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Mon, 24 Oct 2022 04:07:28 +0000
Message-ID: <197478.rc1002867591@nixpkgs.nixlore.dev>
In-Reply-To: <197478.rc1002866249@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev> <197478.rc1002866249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#discussion_r1002867591
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-llvm-cov/default.nix b/pkgs/development/tools/rust/cargo-llvm-cov/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    inherit owner repo;
> +    rev = "v${version}";
> +    sha256 = "sha256-2O0MyL4SF/2AUpgWYUDWQ5dDpa84pwmnKGtAaWi5bwQ=";
> +  };
> +
> +  cargoLock.lockFile = ./Cargo.lock;

~~This isn't possible, see https://github.com/NixOS/nixpkgs/pull/197453#issuecomment-1288327966 and https://github.com/NixOS/nixpkgs/pull/197453#issuecomment-1288334298.~~ ninja'd

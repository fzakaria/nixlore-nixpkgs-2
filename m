From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bcachefs-tools: unstable-2023-01-31 -> unstable-2023-05-13
Date: Fri, 19 May 2023 14:57:55 +0000
Message-ID: <231609.rc1199063392@nixpkgs.nixlore.dev>
In-Reply-To: <231609.rc1197755427@nixpkgs.nixlore.dev>
References: <231609@nixpkgs.nixlore.dev> <231609.rc1197755427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231609#discussion_r1199063392
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -2,77 +2,94 @@
> [...]
>  
> +  cargoRoot = "rust-src";
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "bindgen-0.64.0" = "sha256-GNG8as33HLRYJGYe0nw6qBzq86aHiGonyynEM7gaEE4=";
> +    };
> +  };

Got it, thanks.

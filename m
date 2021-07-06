From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: init at 0.9.2
Date: Tue, 06 Jul 2021 15:43:19 +0000
Message-ID: <128889.rc664673592@nixpkgs.nixlore.dev>
In-Reply-To: <128889.rc664668759@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev> <128889.rc664668759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889#discussion_r664673592
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  autoPatchelfHook,
> +  cmake,
> +  tbb,
> +  llvmPackages_latest,
> +  xxHash,
> +  zlib,
> +  openssl,
> +}:

As long as we don't have an official style guide that specifies the preferred formatting in this situation, I call this opinionated.

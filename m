From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klee: 2.3 -> 3.0
Date: Sat, 24 Jun 2023 23:20:44 +0000
Message-ID: <238964.rc1240968548@nixpkgs.nixlore.dev>
In-Reply-To: <238964.patch.558af1d8a580@nixpkgs.nixlore.dev>
References: <238964@nixpkgs.nixlore.dev> <238964.patch.558af1d8a580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238964#discussion_r1240968548
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
> @@ -45,30 +45,24 @@ let
> [...]
> +    hash = "sha256-y5lWmtIcLAthQ0oHYQNd+ir75YaxHZR9Jgiz+ZUFQjY=";
>    };
>  
> +  nativeBuildInputs = [ cmake ];
>    buildInputs = [
>      cryptominisat
>      gperftools
> -    lit # Configure phase checking for lit

We should remove the `lit` function argument too (around line 16)

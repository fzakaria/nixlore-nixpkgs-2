From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klee: 2.3 -> 3.0
Date: Sun, 25 Jun 2023 23:15:39 +0000
Message-ID: <238964.rc1241320706@nixpkgs.nixlore.dev>
In-Reply-To: <238964.rc1240968548@nixpkgs.nixlore.dev>
References: <238964@nixpkgs.nixlore.dev> <238964.rc1240968548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238964#discussion_r1241320706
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

Oops, somehow missed that. Sounds good.

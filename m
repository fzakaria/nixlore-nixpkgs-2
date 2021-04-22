From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stork: 1.1.0 -> 1.2.0
Date: Thu, 22 Apr 2021 03:50:57 +0000
Message-ID: <120133.rc618061009@nixpkgs.nixlore.dev>
In-Reply-To: <120133.rc618056732@nixpkgs.nixlore.dev>
References: <120133@nixpkgs.nixlore.dev> <120133.rc618056732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120133#discussion_r618061009
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stork/default.nix b/pkgs/applications/misc/stork/default.nix
> @@ -1,20 +1,26 @@
> [...]
> -    sha256 = "sha256-pBJ9n1pQafXagQt9bnj4N1jriczr47QLtKiv+UjWgTg=";
> +    sha256 = "sha256-gPrXeS7XT38Dil/EBwmeKIJrmPlEK+hmiyHi4p28tl0=";
>    };
>  
> -  cargoSha256 = "sha256-u8L4ZeST4ExYB2y8E+I49HCy41dOfhR1fgPpcVMVDuk=";
> +  cargoSha256 = "sha256-9YKCtryb9mTPz9iWE7Iuk2SKgV0knWRbaouF+1DCjv8=";
> +
> +  nativeBuildInputs = [ openssl.dev pkg-config ];

That mistake of mine explains why I had to manually set `PKG_CONFIG_PATH`, thanks. I've force-pushed with `openssl` correctly in `buildInputs` after running the same tests.

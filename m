From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 0.12.0 -> 1.0.0-alpha
Date: Mon, 09 Nov 2020 18:14:21 +0000
Message-ID: <102968.rc520018509@nixpkgs.nixlore.dev>
In-Reply-To: <102968.rc518422899@nixpkgs.nixlore.dev>
References: <102968@nixpkgs.nixlore.dev> <102968.rc518422899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102968#discussion_r520018509
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/anu/default.nix b/pkgs/applications/version-management/anu/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, clang
> +, libclang
> +, libsodium
> +, openssl
> +, xxHash
> +, zstd
> +, CoreServices
> +, Security

Indeed, passing dependencies in regardless of the platform is the idiomatic approach. We don't reference platform specific dependencies with pkgs.hello instead of passing them in as arguments either.

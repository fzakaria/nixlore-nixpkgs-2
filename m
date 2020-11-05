From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 0.12.0 -> 1.0.0-alpha
Date: Thu, 05 Nov 2020 23:41:54 +0000
Message-ID: <102968.rc518437187@nixpkgs.nixlore.dev>
In-Reply-To: <102968.rc518422899@nixpkgs.nixlore.dev>
References: <102968@nixpkgs.nixlore.dev> <102968.rc518422899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102968#discussion_r518437187
X-GitHub-Login: cole-h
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

Strange, I built it on NixOS just fine without that...

From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pagefind: init at 1.0.3
Date: Thu, 14 Sep 2023 16:41:56 +0000
Message-ID: <247773.rc1326246935@nixpkgs.nixlore.dev>
In-Reply-To: <247773.rc1326237484@nixpkgs.nixlore.dev>
References: <247773@nixpkgs.nixlore.dev> <247773.rc1326237484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247773#discussion_r1326246935
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pagefind/default.nix b/pkgs/applications/misc/pagefind/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +      cd pagefind_web_js
> +      npm run build-coupled
> +    )
> +
> +    (
> +      cd pagefind_web
> +      export HOME=$(mktemp -d)
> +      export RUSTFLAGS="-C linker=lld"

it's only for certain architectures unfortunately so all good https://github.com/rust-lang/rust/pull/109721/files

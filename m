From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pagefind: init at 1.0.3
Date: Thu, 14 Sep 2023 16:35:24 +0000
Message-ID: <247773.rc1326237484@nixpkgs.nixlore.dev>
In-Reply-To: <247773.patch.35b738907488@nixpkgs.nixlore.dev>
References: <247773@nixpkgs.nixlore.dev> <247773.patch.35b738907488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247773#discussion_r1326237484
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

I can't find the reference, but IIRC lld is now the default linker on rust from a couple of versions back.

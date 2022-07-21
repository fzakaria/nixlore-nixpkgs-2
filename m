From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introducing lib.symbols
Date: Thu, 21 Jul 2022 09:17:35 +0000
Message-ID: <182320.rc926450616@nixpkgs.nixlore.dev>
In-Reply-To: <182320.patch.69678f2e2188@nixpkgs.nixlore.dev>
References: <182320@nixpkgs.nixlore.dev> <182320.patch.69678f2e2188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182320#discussion_r926450616
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/symbols.nix b/lib/symbols.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +     Usage:
> +       mkSymbol "mydescription"
> +  */
> +  mkSymbol = description:
> +    { __toString = _: description; };
> +
> +  # ---- list of global symbols ----

Some documentation about the scope of what you consider a global symbol, should be added here.

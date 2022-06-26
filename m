From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasynth: new package
Date: Sun, 26 Jun 2022 12:03:07 +0000
Message-ID: <179094.rc906803887@nixpkgs.nixlore.dev>
In-Reply-To: <179094.patch.85ab32d794ce@nixpkgs.nixlore.dev>
References: <179094@nixpkgs.nixlore.dev> <179094.patch.85ab32d794ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179094#discussion_r906803887
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wasynth/default.nix b/pkgs/development/tools/wasynth/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    description = "WebAssembly translation tools for various languages";
> +    longDescription = ''
> +      Wasynth provides the following WebAssembly translation tools:
> +       * wasm2luajit: translate WebAssembly to LuaJIT source code
> +       * wasm2luau: translate WebAssembly Luau source code
> +    '';
> +    homepage = "https://github.com/Rerumu/Wasynth";
> +    license = with licenses; [ gpl3 ];

gpl3Only or gpl3Plus?

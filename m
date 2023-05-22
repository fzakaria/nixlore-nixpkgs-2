From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 22 May 2023 19:01:45 +0000
Message-ID: <217428.rc1200919428@nixpkgs.nixlore.dev>
In-Reply-To: <217428.rc1200851384@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.rc1200851384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1200919428
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -294,6 +294,7 @@ rec {
>      openbsd  = { execFormat = elf;     families = { inherit bsd; }; };
>      solaris  = { execFormat = elf;     families = { }; };
>      wasi     = { execFormat = wasm;    families = { }; };
> +    emscripten     = { execFormat = wasm;    families = { }; };

Best would be to adjust the alignment of the others to match.

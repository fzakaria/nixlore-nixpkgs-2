From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure-lsp: 2021.06.01-16.19.44 -> 2021.07.12-12.30.59
Date: Mon, 12 Jul 2021 19:22:29 +0000
Message-ID: <130038.rc668193962@nixpkgs.nixlore.dev>
In-Reply-To: <130038.patch.9fb637ac66bc@nixpkgs.nixlore.dev>
References: <130038@nixpkgs.nixlore.dev> <130038.patch.9fb637ac66bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130038#discussion_r668193962
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
> @@ -1,28 +1,26 @@
> [...]
> +    sha256 = "02k1k0slh1lm7k43d52jvgl0fdyp9gcr8csbr6yi71qbhy0axrmp";
>    };
>  
>    GRAALVM_HOME = graalvm11-ce;
>    CLOJURE_LSP_JAR = jar;
>    CLOJURE_LSP_XMX = "-J-Xmx4g";
>  
> -  patches = lib.optionals stdenv.isDarwin [ ./disable-check-toolchain.patch ];

Removed this as it's already on this release

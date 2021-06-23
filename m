From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] graalvm: fix graalvm dependencies compilation on darwin
Date: Wed, 23 Jun 2021 11:38:43 +0000
Message-ID: <127882.rc657010863@nixpkgs.nixlore.dev>
In-Reply-To: <127882.patch.b19285d9f6ee@nixpkgs.nixlore.dev>
References: <127882@nixpkgs.nixlore.dev> <127882.patch.b19285d9f6ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127882#discussion_r657010863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
> @@ -52,7 +62,7 @@ stdenv.mkDerivation rec {
>      description = "Language Server Protocol (LSP) for Clojure";
>      homepage = "https://github.com/clojure-lsp/clojure-lsp";
>      license = licenses.mit;
> -    maintainers = [ maintainers.ericdallo ];
> +    maintainers = [ maintainers.ericdallo maintainers.babariviere ];

```suggestion
    maintainers = with maintainers; [ ericdallo babariviere ];
```

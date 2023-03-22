From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Wed, 22 Mar 2023 19:24:55 +0000
Message-ID: <217428.rc1145303357@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1145303357
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -331,4 +331,9 @@ rec {
>    ghcjs = {
>      config = "js-unknown-ghcjs";
>    };
> +
> +  # Emscripten
> +  emscripten = {
> +    config = "wasm32-emscripten";

```suggestion
    config = "wasm32-unknown-emscripten";
```

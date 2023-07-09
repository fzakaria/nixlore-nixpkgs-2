From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Sun, 09 Jul 2023 11:09:52 +0000
Message-ID: <217428.rc1257461789@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1257461789
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/emscripten.section.md b/doc/languages-frameworks/emscripten.section.md
> @@ -4,179 +4,51 @@
> [...]
>  This section of the manual covers how to use `emscripten` in nixpkgs.
>  
> -Minimal requirements:
> +## Declarative usage (with `mkDerivation`) {#emscripten-declarative-usage}
>  
> -* nix
> -* nixpkgs
> +This mode is far more power full since this makes use of `nix` for

```suggestion
This mode is far more powerful since this makes use of `nix` for
```

Though this sentence doesn't really make sense: More powerful than what? Imperative Usage is only described later on…

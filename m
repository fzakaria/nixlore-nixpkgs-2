From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: cargo: Use rustc and cargo built on Build for cross-compiling
Date: Tue, 07 Jun 2022 10:57:58 +0000
Message-ID: <176694.rc891074585@nixpkgs.nixlore.dev>
In-Reply-To: <176694.patch.9ee10432a4b7@nixpkgs.nixlore.dev>
References: <176694@nixpkgs.nixlore.dev> <176694.patch.9ee10432a4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176694#discussion_r891074585
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -10,6 +10,7 @@
>  , version
>  , sha256
>  , patches ? []
> +, fast_cross

```suggestion
, fastCross
```

Otherwise it's inconsistent with every other option / variable.

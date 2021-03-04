From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.18.2 -> 0.19.3
Date: Thu, 04 Mar 2021 01:11:40 +0000
Message-ID: <115025.rc586933987@nixpkgs.nixlore.dev>
In-Reply-To: <115025.patch.c4bca174ff71@nixpkgs.nixlore.dev>
References: <115025@nixpkgs.nixlore.dev> <115025.patch.c4bca174ff71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115025#discussion_r586933987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -101,6 +123,7 @@ in rustPlatform.buildRustPackage {
>      };
>      inherit grammars;
>      inherit builtGrammars;
> +    inherit allGrammars;

```suggestion
    inherit grammars builtGrammars allGrammars;
```

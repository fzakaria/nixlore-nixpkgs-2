From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_3: 3.8.2 -> 3.9.0
Date: Wed, 28 Jun 2023 14:15:47 +0000
Message-ID: <239931.rc1245286899@nixpkgs.nixlore.dev>
In-Reply-To: <239931.patch.375d965dac08@nixpkgs.nixlore.dev>
References: <239931@nixpkgs.nixlore.dev> <239931.patch.375d965dac08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239931#discussion_r1245286899
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/dune/3.nix b/pkgs/development/tools/ocaml/dune/3.nix
> @@ -6,11 +6,11 @@ else
> [...]
>    pname = "dune";
> -  version = "3.8.2";
> +  version = "3.9.0";
>  
>    src = fetchurl {
>      url = "https://github.com/ocaml/dune/releases/download/${version}/dune-${version}.tbz";
> -    sha256 = "sha256-Wm7HkBKGFra0ZhZCf6nI8roNbvWkBb+P28b4LcDZNf0=";
> +    sha256 = "sha256-xIJaneRUrt9FDC2yWsNTAz4x0yap0bS3os1yYGOb1UQ=";

```suggestion
    hash = "sha256-xIJaneRUrt9FDC2yWsNTAz4x0yap0bS3os1yYGOb1UQ=";
```

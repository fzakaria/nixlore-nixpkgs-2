From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] klee: 2.2 -> 2.3
Date: Thu, 07 Jul 2022 12:10:38 +0000
Message-ID: <180466.rc915798423@nixpkgs.nixlore.dev>
In-Reply-To: <180466.patch.48bc488f8a7c@nixpkgs.nixlore.dev>
References: <180466@nixpkgs.nixlore.dev> <180466.patch.48bc488f8a7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180466#discussion_r915798423
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
> @@ -36,31 +35,43 @@
> [...]
> +    sqlite
> +    lit # Configure phase checking for lit
>    ];
> +
>    nativeBuildInputs = [
> -    cmake clang_9
> +    cmake
> +    clang

```suggestion
    clang
    cmake
```

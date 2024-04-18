From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document disabling cargo phases in Rust builds
Date: Thu, 18 Apr 2024 14:44:32 +0000
Message-ID: <247035.rc1570907507@nixpkgs.nixlore.dev>
In-Reply-To: <247035.patch.0b55a4f0d4da@nixpkgs.nixlore.dev>
References: <247035@nixpkgs.nixlore.dev> <247035.patch.0b55a4f0d4da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247035#discussion_r1570907507
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -397,9 +397,13 @@ In this scenario, the `checkPhase` will be ran in `debug` mode as well.
>  
>  Some packages may use custom scripts for building/installing, e.g. with a `Makefile`.
>  In these cases, it's recommended to override the `buildPhase`/`installPhase`/`checkPhase`.
> -
>  Otherwise, some steps may fail because of the modified directory structure of `target/`.
>  
> +If you want to run targets from a `Makefile`, instead of overriding the phases,

```suggestion
If you want to run hooks from other build systems, instead of overriding the phases,
```

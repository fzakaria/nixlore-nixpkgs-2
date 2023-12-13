From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 13 Dec 2023 23:53:52 +0000
Message-ID: <234651.rc1426002486@nixpkgs.nixlore.dev>
In-Reply-To: <234651.r1780668314@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.r1780668314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1426002486
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -58,6 +58,11 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - `libass` now uses the native CoreText backend on Darwin, which may fix subtitle rendering issues with `mpv`, `ffmpeg`, etc.
>  
> +- [`lib.customisation.extendMkDerivation`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.customisation.extendMkDerivation) is introduced to define a build helper supporting [fixed-point arguments](https://nixos.org/manual/nixpkgs/unstable#chap-build-helpers-finalAttrs) (`(finalAttrs: { ... })`) based on an existing one with such support.
> +  It can convert existing build helper definitions to take fixed-point arguments with little expression changes.
> +
> +  See https://nixos.org/manual/nixpkgs/unstable#sec-build-helper-extendMkDerivation for detail.

```suggestion
  See [](#sec-build-helper-extendMkDerivation) for details.
```

Or whatever the implicit link text syntax is here

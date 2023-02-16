From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: Building a stdenv package in nix-shell
Date: Thu, 16 Feb 2023 14:59:24 +0000
Message-ID: <216650.rc1108595188@nixpkgs.nixlore.dev>
In-Reply-To: <216650.patch.a44f389aaef1@nixpkgs.nixlore.dev>
References: <216650@nixpkgs.nixlore.dev> <216650.patch.a44f389aaef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216650#discussion_r1108595188
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -95,6 +95,27 @@ installPhase() {
>  genericBuild
>  ```
>  
> +### Building a `stdenv` package in `nix-shell` {#sec-building-stdenv-package-in-nix-shell}
> +
> +To build a `stdenv` package in a `nix-shell`, use

```suggestion
To build a `stdenv` package in a [`nix-shell`](https://nixos.org/manual/nix/unstable/command-ref/nix-shell.html), use
```

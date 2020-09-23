From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Wed, 23 Sep 2020 11:46:36 +0000
Message-ID: <98541.rc493491582@nixpkgs.nixlore.dev>
In-Reply-To: <98541.patch.8946ff8d7131@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev> <98541.patch.8946ff8d7131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#discussion_r493491582
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -157,9 +180,26 @@ in rec {
> [...]
> +        };
>        };
>  
>        llvmPackages_7 = {
> +        clang-unwrapped = {
> +          name = "bootstrap-stage0-clang";
> +          outPath = bootstrapTools;
> +          version = bootstrapClangVersion;

Why is this needed?

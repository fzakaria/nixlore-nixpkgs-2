From: "sbancuz" <sbancuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.catppuccin: unstable-2023-07-15 -> unstable-2023-08-21
Date: Wed, 30 Aug 2023 12:59:05 +0000
Message-ID: <252120.rc1310237211@nixpkgs.nixlore.dev>
In-Reply-To: <252120.rc1310004360@nixpkgs.nixlore.dev>
References: <252120@nixpkgs.nixlore.dev> <252120.rc1310004360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252120#discussion_r1310237211
X-GitHub-Login: sbancuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -92,12 +92,12 @@ in rec {
> [...]
> +    version = "unstable-2023-08-21";
>      src = fetchFromGitHub {
>        owner = "catppuccin";
>        repo = "tmux";
> -      rev = "e7b50832f9bc59b0b5ef5316ba2cd6f61e4e22fc";
> -      hash = "sha256-9ZfUqEKEexSh06QyR5C+tYd4tNfBi3PsA+STzUv4+/s=";
> +      rev = "7a284c98e5df4cc84a1a45ad633916f0b2b916b2";
> +      sha256 = "1w2vccjxsm8h82299w6vl4lqvlni5i1dsk65ny97cz8491dk25wg";

I will accept your change but just for my own education, @SuperSandro2000 how did you get this hash and what's the difference?

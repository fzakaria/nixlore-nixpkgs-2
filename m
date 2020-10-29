From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: z80: add cross-compile support
Date: Thu, 29 Oct 2020 15:01:55 +0000
Message-ID: <101993.rc514328971@nixpkgs.nixlore.dev>
In-Reply-To: <101993.patch.d8bc50396e98@nixpkgs.nixlore.dev>
References: <101993@nixpkgs.nixlore.dev> <101993.patch.d8bc50396e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101993#discussion_r514328971
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -304,6 +305,12 @@ stdenv.mkDerivation {
>        done
>      ''
>  
> +    + optionalString (libc != null && targetPlatform.isZ80) ''
> +      for isa in z80; do

Is this supposed to grow?

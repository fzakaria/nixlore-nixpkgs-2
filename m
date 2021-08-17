From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Fix overriding + `overrideAttrs`
Date: Tue, 17 Aug 2021 16:37:07 +0000
Message-ID: <134463.rc690539905@nixpkgs.nixlore.dev>
In-Reply-To: <134463.rc690523623@nixpkgs.nixlore.dev>
References: <134463@nixpkgs.nixlore.dev> <134463.rc690523623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134463#discussion_r690539905
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -7,7 +9,7 @@ let
>      # to build it. This is a bit confusing for cross compilation.
>      inherit (stdenv) hostPlatform;
>    };
> -in rec {
> +in
>    # `mkDerivation` wraps the builtin `derivation` function to

I was thinking of fixing that in a separate commit to help with git blame, but I should make it part of this PR yes.

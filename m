From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce withCFlags
Date: Tue, 11 Jan 2022 21:32:25 +0000
Message-ID: <135533.rc782540987@nixpkgs.nixlore.dev>
In-Reply-To: <135533.rc782466708@nixpkgs.nixlore.dev>
References: <135533@nixpkgs.nixlore.dev> <135533.rc782466708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135533#discussion_r782540987
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -251,7 +251,7 @@ rec {
>           (self: super: { stdenv = super.withCFlags { stdenv = super.stdenv; compilerFlags = [ "-funroll-loops" "-O3" ]; }; })
>         ];
>    */
> -  withCFlags = { stdenv, compilerFlags }:
> +  withCFlags = stdenv: compilerFlags:

Fixed and rebased.

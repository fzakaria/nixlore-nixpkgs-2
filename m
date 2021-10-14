From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stdenv: add sparc64 cross-compilation support
Date: Thu, 14 Oct 2021 20:17:29 +0000
Message-ID: <141451.rc729310503@nixpkgs.nixlore.dev>
In-Reply-To: <141451.rc727719432@nixpkgs.nixlore.dev>
References: <141451@nixpkgs.nixlore.dev> <141451.rc727719432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141451#discussion_r729310503
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -11,7 +11,7 @@
>  
>        lib = import ./lib;
>  
> -      systems = lib.systems.supported.hydra;
> +      systems = lib.platforms.all;

If a flakes person can confirm this is OK, this PR looks good to me. Or we can just punt on this, because I AFIAK this the thing the about flakes in general that's being debated right now.

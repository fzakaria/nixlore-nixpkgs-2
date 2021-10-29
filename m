From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Fri, 29 Oct 2021 11:06:07 +0000
Message-ID: <126411.rc739141016@nixpkgs.nixlore.dev>
In-Reply-To: <126411.rc734714991@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.rc734714991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r739141016
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
> @@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "lib" "dev" "man" ];
>  
> +  patches = [ ./0001-TargetConditionals.patch ];

Sounds sensible.  I don't see a branch on the version of the package — have I missed it, am I misunderstanding, or did you forget to push or something?

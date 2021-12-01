From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Julia changes related to the release of 1.7.0
Date: Wed, 01 Dec 2021 18:45:56 +0000
Message-ID: <148170.rc760477464@nixpkgs.nixlore.dev>
In-Reply-To: <148170.patch.6cbd21cb0217@nixpkgs.nixlore.dev>
References: <148170@nixpkgs.nixlore.dev> <148170.patch.6cbd21cb0217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148170#discussion_r760477464
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.7-bin.nix b/pkgs/development/compilers/julia/1.7-bin.nix
> @@ -62,19 +61,11 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = {
> -    description = "High-level, high-performance dynamic language for technical computing";
> +    description = "High-level, high-performance dynamic language for technical computing.";

https://nixos.org/manual/nixpkgs/stable/#var-meta-description

> Don’t include a period at the end.

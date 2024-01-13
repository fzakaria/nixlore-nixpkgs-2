From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capstone: 4.0.2 -> 5.0.1
Date: Sat, 13 Jan 2024 22:13:33 +0000
Message-ID: <252945.rc1451613709@nixpkgs.nixlore.dev>
In-Reply-To: <252945.patch.bc873de054aa@nixpkgs.nixlore.dev>
References: <252945@nixpkgs.nixlore.dev> <252945.patch.bc873de054aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252945#discussion_r1451613709
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/capstone/default.nix b/pkgs/development/libraries/capstone/default.nix
> @@ -3,25 +3,37 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "capstone";
> -  version = "4.0.2";
> +  version = "5.0.1";
>  
>    src = fetchFromGitHub {
>      owner = "aquynh";

the repo owner has been renamed to `capstone-engine`, we might want to update that

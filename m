From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 2.0.1 -> 2.0.10
Date: Tue, 20 Jul 2021 08:00:41 +0000
Message-ID: <130723.rc672896851@nixpkgs.nixlore.dev>
In-Reply-To: <130723.rc672891460@nixpkgs.nixlore.dev>
References: <130723@nixpkgs.nixlore.dev> <130723.rc672891460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130723#discussion_r672896851
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
> @@ -2,23 +2,15 @@
> [...]
>      rev = "version_${version}";
> -    sha256 = "1mqpb6yy87aifpbcy0lczi3bp6kddrwi6d0g6lrhjrdxx2kvbdag";
> +    sha256 = "1a6ixxm1f8mrr9mn6a0pimajdzsdr4w1qhr92skxq67168vvc1ic";
>    };
>  
> -  patches = [
> -    # Adds --minimize-wasm-changes option required by emscripten 2.0.1
> -    (fetchpatch {

Done.

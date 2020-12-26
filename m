From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Synchronize cross-stdenv LLVM input with pkgs.llvmPackages
Date: Sat, 26 Dec 2020 17:59:20 +0000
Message-ID: <107594.rc549015825@nixpkgs.nixlore.dev>
In-Reply-To: <107594.rc548911030@nixpkgs.nixlore.dev>
References: <107594@nixpkgs.nixlore.dev> <107594.rc548911030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107594#discussion_r549015825
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -66,7 +66,7 @@ in lib.init bootStages ++ [
>             else if crossSystem.isDarwin
>               then buildPackages.llvmPackages.clang
>             else if crossSystem.useLLVM or false
> -             then buildPackages.llvmPackages_8.lldClang

WASM. I often use it when testing because its much faster to bootstrap.

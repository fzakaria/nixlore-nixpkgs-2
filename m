From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Synchronize cross-stdenv LLVM input with pkgs.llvmPackages
Date: Fri, 25 Dec 2020 20:55:33 +0000
Message-ID: <107594.rc548911030@nixpkgs.nixlore.dev>
In-Reply-To: <107594.patch.ee74ca3aa678@nixpkgs.nixlore.dev>
References: <107594@nixpkgs.nixlore.dev> <107594.patch.ee74ca3aa678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107594#discussion_r548911030
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -66,7 +66,7 @@ in lib.init bootStages ++ [
>             else if crossSystem.isDarwin
>               then buildPackages.llvmPackages.clang
>             else if crossSystem.useLLVM or false
> -             then buildPackages.llvmPackages_8.lldClang

Who is actually using this cross `useLLVM`?

From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey: use the same LLVM as rustc
Date: Tue, 22 Mar 2022 19:31:26 +0000
Message-ID: <165307.rc832552163@nixpkgs.nixlore.dev>
In-Reply-To: <165307.rc832522749@nixpkgs.nixlore.dev>
References: <165307@nixpkgs.nixlore.dev> <165307.rc832522749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165307#discussion_r832552163
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/78.nix b/pkgs/development/interpreters/spidermonkey/78.nix
> @@ -52,7 +51,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      autoconf213
>      cargo
> -    llvmPackages_12.llvm # for llvm-objdump
> +    rustc.llvm # for llvm-objdump

Great catch!  What confusing naming.  Fixed.

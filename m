From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: 1.20.1 -> 1.24.0
Date: Fri, 06 Nov 2020 15:44:25 +0000
Message-ID: <102964.rc518835770@nixpkgs.nixlore.dev>
In-Reply-To: <102964.patch.b936e6f3b307@nixpkgs.nixlore.dev>
References: <102964@nixpkgs.nixlore.dev> <102964.patch.b936e6f3b307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102964#discussion_r518835770
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ldc/generic.nix b/pkgs/development/compilers/ldc/generic.nix
> @@ -56,16 +56,14 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [
> -    cmake ninja makeWrapper unzip ldcBootstrap lit lit.python
> +    cmake ldcBootstrap lit lit.python llvm_11 makeWrapper ninja unzip
>    ]
>    ++ stdenv.lib.optionals stdenv.hostPlatform.isDarwin [
>      darwin.apple_sdk.frameworks.Foundation
>      # https://github.com/NixOS/nixpkgs/issues/57120
>      # https://github.com/NixOS/nixpkgs/pull/59197#issuecomment-481972515

What do these comments refer to now? Could probably remove these.

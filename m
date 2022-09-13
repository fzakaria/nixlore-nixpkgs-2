From: "npatsakula" <npatsakula@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 1.10.0 -> 1.12.1
Date: Tue, 13 Sep 2022 17:05:04 +0000
Message-ID: <190913.rc969881627@nixpkgs.nixlore.dev>
In-Reply-To: <190913.rc969141815@nixpkgs.nixlore.dev>
References: <190913@nixpkgs.nixlore.dev> <190913.rc969141815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190913#discussion_r969881627
X-GitHub-Login: npatsakula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/libtorch/binary-hashes.nix b/pkgs/development/libraries/science/math/libtorch/binary-hashes.nix
> @@ -16,4 +16,21 @@ version : builtins.getAttr version {
> [...]
> +    x86_64-linux-cpu = {
> +      name = "libtorch-cxx11-abi-shared-with-deps-1.12.1-cpu.zip";
> +      url = "https://download.pytorch.org/libtorch/cpu/libtorch-cxx11-abi-shared-with-deps-1.12.1%2Bcpu.zip";
> +      hash = "sha256-bHhC0WTli9vDJv56TaT6iA/d8im9zRkK1TlBuqkh4Wg=";
> +    };
> +    x86_64-linux-cuda = {
> +      name = "libtorch-cxx11-abi-shared-with-deps-1.12.1-cu113.zip";
> +      url = "https://download.pytorch.org/libtorch/cu113/libtorch-cxx11-abi-shared-with-deps-1.12.1%2Bcu113.zip";

Yes, you're right. I fixed this and hashes. Can i ask for review?

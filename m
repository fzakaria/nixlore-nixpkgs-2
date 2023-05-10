From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin.stdenv: Update to LLVM 15 and clang to 15.0.7
Date: Wed, 10 May 2023 20:08:43 +0000
Message-ID: <229786.rc1190348254@nixpkgs.nixlore.dev>
In-Reply-To: <229786.rc1190151577@nixpkgs.nixlore.dev>
References: <229786@nixpkgs.nixlore.dev> <229786.rc1190151577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229786#discussion_r1190348254
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -385,8 +385,8 @@ rec {
>  
>    apple-m1 = {
>      gcc = {
> -      arch = "armv8.3-a+crypto+sha2+aes+crc+fp16+lse+simd+ras+rdm+rcpc";
> -      cpu = "apple-a13";
> +      arch = "armv8.5a+crc+crypto+dotprod+fp16fml+ras+lse+rdm+rcpc+sm4+sha3+sha2+aes";
> +      cpu = "apple-m1";

Not as far as I can tell. There’s an open issue at iains/gcc-darwin-arm64#86 for support.

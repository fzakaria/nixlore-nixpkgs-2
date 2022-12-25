From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.coincurve: 17.0.0 -> 18.0.0
Date: Sun, 25 Dec 2022 22:12:43 +0000
Message-ID: <206150.rc1057003149@nixpkgs.nixlore.dev>
In-Reply-To: <206150.patch.e585a385602c@nixpkgs.nixlore.dev>
References: <206150@nixpkgs.nixlore.dev> <206150.patch.e585a385602c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206150#discussion_r1057003149
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/secp256k1/default.nix b/pkgs/tools/security/secp256k1/default.nix
> @@ -4,27 +4,22 @@
> [...]
>  
>    configureFlags = [
>      "--enable-benchmark=no"
>      "--enable-exhaustive-tests=no"
> -    "--enable-experimental"
> -    "--enable-module-ecdh"
> -    "--enable-module-recovery"
> -    "--enable-module-schnorrsig"

For best results with Electra, don't disable the recovery module. Is there a reason to remove the other 2?

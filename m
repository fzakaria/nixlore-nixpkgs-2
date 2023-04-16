From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mrustc: 0.9 -> 0.10
Date: Sun, 16 Apr 2023 19:46:46 +0000
Message-ID: <224970.rc1168009482@nixpkgs.nixlore.dev>
In-Reply-To: <224970.rc1168005231@nixpkgs.nixlore.dev>
References: <224970@nixpkgs.nixlore.dev> <224970.rc1168005231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224970#discussion_r1168009482
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
> @@ -78,8 +72,8 @@ stdenv.mkDerivation rec {
>    makeFlags = [
>      # Use shared mrustc/minicargo/llvm instead of rebuilding them
>      "MRUSTC=${mrustc}/bin/mrustc"
> -    "MINICARGO=${mrustc-minicargo}/bin/minicargo"
> -    "LLVM_CONFIG=${llvm_7.dev}/bin/llvm-config"
> +    #"MINICARGO=${mrustc-minicargo}/bin/minicargo"  # FIXME: uncomment this so minicargo doesn't get rebuilt

we should update the comment or get rid of it so that people can understand the difficulty of the TODO/FIXME

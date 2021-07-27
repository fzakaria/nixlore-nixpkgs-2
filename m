From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.functional-linear-algebra 0.3->0.4
Date: Tue, 27 Jul 2021 07:36:10 +0000
Message-ID: <131634.rc677195548@nixpkgs.nixlore.dev>
In-Reply-To: <131634.patch.721475c83b81@nixpkgs.nixlore.dev>
References: <131634@nixpkgs.nixlore.dev> <131634.patch.721475c83b81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131634#discussion_r677195548
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/functional-linear-algebra/default.nix b/pkgs/development/libraries/agda/functional-linear-algebra/default.nix
> @@ -10,16 +10,15 @@ mkDerivation rec {
> [...]
>    preConfigure = ''
>      sh generate-everything.sh
>    '';
>  
>    meta = with lib; {
> -    # Remove if a version compatible with agda 2.6.2 is made
> -    broken = true;
> +    broken = false;

You can simply remove this line, as `broken` only needs to be set when it is `true`.

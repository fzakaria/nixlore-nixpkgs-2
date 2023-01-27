From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecwolf: replace `fetchurl` with `fetchFromBitbucket` & 1.3.3 -> 1.4.0
Date: Fri, 27 Jan 2023 00:56:04 +0000
Message-ID: <211602.rc1088484708@nixpkgs.nixlore.dev>
In-Reply-To: <211602.rc1085436433@nixpkgs.nixlore.dev>
References: <211602@nixpkgs.nixlore.dev> <211602.rc1085436433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211602#discussion_r1088484708
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ecwolf/default.nix b/pkgs/games/ecwolf/default.nix
> @@ -45,6 +61,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> +    broken = stdenv.isDarwin;

I just submitted #212871 which addresses this issue.

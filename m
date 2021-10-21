From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various cross improvements
Date: Thu, 21 Oct 2021 18:14:33 +0000
Message-ID: <142415.rc733935008@nixpkgs.nixlore.dev>
In-Reply-To: <142415.rc733216647@nixpkgs.nixlore.dev>
References: <142415@nixpkgs.nixlore.dev> <142415.rc733216647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142415#discussion_r733935008
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/m17n-lib/otf.nix b/pkgs/tools/inputmethods/m17n-lib/otf.nix
> @@ -8,6 +8,17 @@ stdenv.mkDerivation rec {
>      sha256 = "0sq6g3xaxw388akws6qrllp3kp2sxgk2dv4j79k6mm52rnihrnv8";
>    };
>  
> +  patches = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [

> Add one :)
> 
> Also please don't apply patches conditionally. They will easily bit rot.

i would but i dont know which file i should add it to.

stdenv or lib?

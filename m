From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pico-sdk: add setup hook for PICO_SDK_PATH variable
Date: Fri, 03 Feb 2023 00:39:30 +0000
Message-ID: <180970.rc1095233144@nixpkgs.nixlore.dev>
In-Reply-To: <180970.patch.8637764d1c3f@nixpkgs.nixlore.dev>
References: <180970@nixpkgs.nixlore.dev> <180970.patch.8637764d1c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180970#discussion_r1095233144
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pico-sdk/default.nix b/pkgs/development/libraries/pico-sdk/default.nix
> @@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ cmake ];
> +  dontPatchelf = true;

Why?

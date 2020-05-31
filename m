From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-media-sdk: remove samples
Date: Sun, 31 May 2020 03:54:38 +0000
Message-ID: <89223.rc432907087@nixpkgs.nixlore.dev>
In-Reply-To: <89223.rc432877480@nixpkgs.nixlore.dev>
References: <89223@nixpkgs.nixlore.dev> <89223.rc432877480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89223#discussion_r432907087
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-media-sdk/default.nix b/pkgs/development/libraries/intel-media-sdk/default.nix
> @@ -11,12 +11,19 @@ stdenv.mkDerivation rec {
>      sha256 = "1p13b4abslq31pbgqf0bzs2ixns85yfdsm94326h2vcg0q7hqc24";
>    };
>  
> -  # patchelf is needed for binaries in $out/share/samples
> -  nativeBuildInputs = [ autoPatchelfHook cmake pkgconfig ];
> +  nativeBuildInputs = [ cmake pkgconfig gtest ];

Done

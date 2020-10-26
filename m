From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geonkick: 2.3.8 -> 2.4.0
Date: Mon, 26 Oct 2020 14:33:22 +0000
Message-ID: <101757.rc512006348@nixpkgs.nixlore.dev>
In-Reply-To: <101757.rc511997292@nixpkgs.nixlore.dev>
References: <101757@nixpkgs.nixlore.dev> <101757.rc511997292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101757#discussion_r512006348
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/geonkick/default.nix b/pkgs/applications/audio/geonkick/default.nix
> @@ -1,28 +1,30 @@
> [...]
>    nativeBuildInputs = [ cmake pkg-config ];
>  
>    buildInputs = [ redkite libsndfile rapidjson libjack2 lv2 libX11 cairo ];
>  
>    # https://github.com/iurie-sw/geonkick/issues/120
> -  cmakeFlags = [ "-DGKICK_REDKITE_SDK_PATH=${redkite}" "-DCMAKE_INSTALL_LIBDIR=lib" ];
> +  cmakeFlags =
> +    [ "-DGKICK_REDKITE_SDK_PATH=${redkite}" "-DCMAKE_INSTALL_LIBDIR=lib" ];

Done.

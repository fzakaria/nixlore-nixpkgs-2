From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.16-12235-a4f4b81e6 -> 0.0.19-12975-37383f421
Date: Tue, 12 Oct 2021 19:47:19 +0000
Message-ID: <141296.rc727441505@nixpkgs.nixlore.dev>
In-Reply-To: <141296.patch.659e4b7457a7@nixpkgs.nixlore.dev>
References: <141296@nixpkgs.nixlore.dev> <141296.patch.659e4b7457a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141296#discussion_r727441505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/rpcs3/default.nix b/pkgs/misc/emulators/rpcs3/default.nix
> @@ -38,16 +38,17 @@ mkDerivation {
> [...]
> +    "-DUSE_SYSTEM_WOLFSSL=ON"
> +    "-DUSE_SYSTEM_FAUDIO=ON"
> +    "-DUSE_SYSTEM_PUGIXML=ON"
>      "-DUSE_NATIVE_INSTRUCTIONS=OFF"
>    ];
>  
> -  nativeBuildInputs = [ cmake pkg-config git ];
> +  nativeBuildInputs = [ cmake pkg-config git gcc ];

gcc is part of the default stdenv.

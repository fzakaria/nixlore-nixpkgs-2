From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 1.8.2 -> 1.9.1
Date: Thu, 07 Jul 2022 19:26:01 +0000
Message-ID: <180562.rc916212424@nixpkgs.nixlore.dev>
In-Reply-To: <180562.patch.92ee92f7832b@nixpkgs.nixlore.dev>
References: <180562@nixpkgs.nixlore.dev> <180562.patch.92ee92f7832b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180562#discussion_r916212424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rdkafka/default.nix b/pkgs/development/libraries/rdkafka/default.nix
> @@ -1,17 +1,17 @@
> [...]
> -    sha256 = "sha256-YagvXeusHThUo5/1mMs+r+Nr03vAagdnFMkwX3hJsq4=";
> +    sha256 = "sha256-r5H02HLqiixbShgXDEaYEe4OrQK2En5zuLtMOajEIBM=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config python3 ];
> +  nativeBuildInputs = [ pkg-config python3 which ];
>  
>    buildInputs = [ zlib zstd openssl ];

Can we be more specific in postPatch which files need patching?

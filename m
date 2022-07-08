From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 1.8.2 -> 1.9.1
Date: Fri, 08 Jul 2022 08:47:21 +0000
Message-ID: <180562.rc916602333@nixpkgs.nixlore.dev>
In-Reply-To: <180562.rc916212424@nixpkgs.nixlore.dev>
References: <180562@nixpkgs.nixlore.dev> <180562.rc916212424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180562#discussion_r916602333
X-GitHub-Login: zimbatm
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

I don't see what it would bring us. It's a new dependency in the configure phase, that's it. Once we start patching things, it creates more work to update the library.

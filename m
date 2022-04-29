From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: 0.8.2 -> 0.9.0
Date: Fri, 29 Apr 2022 09:36:11 +0000
Message-ID: <170849.rc861646272@nixpkgs.nixlore.dev>
In-Reply-To: <170849.rc861572727@nixpkgs.nixlore.dev>
References: <170849@nixpkgs.nixlore.dev> <170849.rc861572727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170849#discussion_r861646272
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/default.nix b/pkgs/tools/typesetting/tectonic/default.nix
> @@ -9,25 +9,26 @@
> [...]
>  
> -  cargoSha256 = "sha256-JzYCxsaBuQ5I+FgHVRQPNM32bJlE4H9Fd+48/jXDcr0=";
> +  cargoSha256 = "CH1FdZ7cPrE0V0yjauOjDKrRNioC3MjtcnZaOTkMptc=";
>  
>    nativeBuildInputs = [ pkg-config makeWrapper ];
>  
> -  buildInputs = [ fontconfig harfbuzz openssl ]
> +  buildInputs = [ icu.dev fontconfig harfbuzz openssl ]

Forgot to exclude that after testing something. 
Fixed and pushed. 👍

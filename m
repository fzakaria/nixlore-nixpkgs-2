From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 6.4.5 -> 7.5.2
Date: Wed, 16 Jun 2021 16:30:47 +0000
Message-ID: <126996.rc652856267@nixpkgs.nixlore.dev>
In-Reply-To: <126996.patch.3979f8df9e9b@nixpkgs.nixlore.dev>
References: <126996@nixpkgs.nixlore.dev> <126996.patch.3979f8df9e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126996#discussion_r652856267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpqxx/default.nix b/pkgs/development/libraries/libpqxx/default.nix
> @@ -1,24 +1,24 @@
> [...]
>      rev = version;
> -    sha256 = "0djmjr2b5x5nd2a4idv5j8s6w0kdmvil910iv1kyc7x94dirbrni";
> +    sha256 = "15ifd28v6xbbx931icydy8xmkd8030b20xzqjja6vwwvzss2w9fa";
>    };
>  
> -  nativeBuildInputs = [ gnused python2 ];
> -  buildInputs = [ postgresql doxygen xmlto ];
> +  nativeBuildInputs = [ gnused python39 ];

Can we use python3?

From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ima-evm-utils: 1.1 -> 1.4
Date: Tue, 25 Jan 2022 01:24:02 +0000
Message-ID: <156395.rc791282513@nixpkgs.nixlore.dev>
In-Reply-To: <156395.rc791254804@nixpkgs.nixlore.dev>
References: <156395@nixpkgs.nixlore.dev> <156395.rc791254804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156395#discussion_r791282513
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ima-evm-utils/default.nix b/pkgs/os-specific/linux/ima-evm-utils/default.nix
> @@ -2,20 +2,18 @@
> [...]
> -    sha256 = "1dhfw6d9z4dv82q9zg2g025hgr179kamz9chy7v5w9b71aam8jf8";
> +    sha256 = "1zmyv82232lzqk52m0s7fap9zb9hb1x6nsi5gznk0cbsnq2m67pc";
>    };
>  
>    nativeBuildInputs = [ autoreconfHook pkg-config ];
>    buildInputs = [ openssl attr keyutils asciidoc libxslt ];
>  
> -  patches = [ ./xattr.patch ];

done

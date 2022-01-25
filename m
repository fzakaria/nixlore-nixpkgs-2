From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ima-evm-utils: 1.1 -> 1.4
Date: Tue, 25 Jan 2022 00:15:47 +0000
Message-ID: <156395.rc791254804@nixpkgs.nixlore.dev>
In-Reply-To: <156395.patch.3ba3702e624d@nixpkgs.nixlore.dev>
References: <156395@nixpkgs.nixlore.dev> <156395.patch.3ba3702e624d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156395#discussion_r791254804
X-GitHub-Login: ghost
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

Should [this file](https://github.com/NixOS/nixpkgs/blob/815a1e0a1540ee247bd807785122872080380aa4/pkgs/os-specific/linux/ima-evm-utils/xattr.patch) be removed as well?

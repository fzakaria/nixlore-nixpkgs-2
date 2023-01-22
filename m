From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] level-zero: 1.8.12 -> 1.9.4
Date: Sun, 22 Jan 2023 23:55:24 +0000
Message-ID: <211792.rc1083569821@nixpkgs.nixlore.dev>
In-Reply-To: <211792.rc1083411036@nixpkgs.nixlore.dev>
References: <211792@nixpkgs.nixlore.dev> <211792.rc1083411036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211792#discussion_r1083569821
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-compute-runtime/default.nix b/pkgs/os-specific/linux/intel-compute-runtime/default.nix
> @@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-CWiWkv3CmHhXAk2M92voeQ06ximSOnT9hgIA4rIxWmM=";
>    };
>  
> +  patches = [ ./fix_typo.patch ];

You can directly refer to the commit as https://github.com/intel/compute-runtime/commit/c54e968508aee6aa742e7b1514867a4b566fec7e.patch, which is immutable.

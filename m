From: "Jingles52" <Jingles52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] level-zero: 1.8.12 -> 1.9.4
Date: Sun, 22 Jan 2023 19:42:21 +0000
Message-ID: <211792.rc1083532277@nixpkgs.nixlore.dev>
In-Reply-To: <211792.rc1083411036@nixpkgs.nixlore.dev>
References: <211792@nixpkgs.nixlore.dev> <211792.rc1083411036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211792#discussion_r1083532277
X-GitHub-Login: Jingles52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-compute-runtime/default.nix b/pkgs/os-specific/linux/intel-compute-runtime/default.nix
> @@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-CWiWkv3CmHhXAk2M92voeQ06ximSOnT9hgIA4rIxWmM=";
>    };
>  
> +  patches = [ ./fix_typo.patch ];

Why? I could link to https://patch-diff.githubusercontent.com/raw/intel/compute-runtime/pull/609.patch, but it's not upstreamed yet, and it might change.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] level-zero: 1.8.12 -> 1.9.4
Date: Mon, 23 Jan 2023 10:15:04 +0000
Message-ID: <211792.rc1083864876@nixpkgs.nixlore.dev>
In-Reply-To: <211792.rc1083411036@nixpkgs.nixlore.dev>
References: <211792@nixpkgs.nixlore.dev> <211792.rc1083411036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211792#discussion_r1083864876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-compute-runtime/default.nix b/pkgs/os-specific/linux/intel-compute-runtime/default.nix
> @@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-CWiWkv3CmHhXAk2M92voeQ06ximSOnT9hgIA4rIxWmM=";
>    };
>  
> +  patches = [ ./fix_typo.patch ];

Fixing and force pushing that if github allows

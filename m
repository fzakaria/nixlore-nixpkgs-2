From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] several typos
Date: Tue, 09 May 2023 08:01:45 +0000
Message-ID: <230753.rc1188276926@nixpkgs.nixlore.dev>
In-Reply-To: <230753@nixpkgs.nixlore.dev>
References: <230753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230753#discussion_r1188276926
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic.nix b/pkgs/applications/virtualization/xen/generic.nix
> @@ -116,7 +116,7 @@ stdenv.mkDerivation (rec {
>      # Remove in-tree qemu stuff in case we build from a tar-ball
>      rm -rf tools/qemu-xen tools/qemu-xen-traditional
>  
> -    # Fix shebangs, mainly for build-scipts
> +    # Fix shebangs, mainly for build-scripts

Same here.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux: expose `KBUILD_IMAGE` as a property of the kernel
Date: Tue, 25 Jul 2023 01:37:21 +0000
Message-ID: <244706.rc1272906535@nixpkgs.nixlore.dev>
In-Reply-To: <244706.patch.d6964c54d044@nixpkgs.nixlore.dev>
References: <244706@nixpkgs.nixlore.dev> <244706.patch.d6964c54d044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244706#discussion_r1272906535
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -424,5 +433,5 @@ stdenv.mkDerivation ({
>  } // optionalAttrs (pos != null) {
>    inherit pos;
>  } // optionalAttrs isModular {
> -  outputs = [ "out" "dev" ];
> +  outputs = [ "out" "dev" "debug" ];

What's going on here?  Seems unrelated.  Should this be part of a separate PR?

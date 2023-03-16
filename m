From: "jkarni" <jkarni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipu6-camera-bin: fix broken install phase
Date: Thu, 16 Mar 2023 15:45:00 +0000
Message-ID: <221500.rc1138911892@nixpkgs.nixlore.dev>
In-Reply-To: <221500.rc1138908297@nixpkgs.nixlore.dev>
References: <221500@nixpkgs.nixlore.dev> <221500.rc1138908297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221500#discussion_r1138911892
X-GitHub-Login: jkarni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix b/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix
> @@ -30,6 +30,7 @@ stdenv.mkDerivation {
>        include \
>        $out/
>  
> +    mkdir -p $out/share/doc
>      install -D ../LICENSE $out/share/doc

Thanks!

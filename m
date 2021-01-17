From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/tools: pkgconfig -> pkg-config (2)
Date: Sun, 17 Jan 2021 10:33:56 +0000
Message-ID: <109613.rc559141634@nixpkgs.nixlore.dev>
In-Reply-To: <109613@nixpkgs.nixlore.dev>
References: <109613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109613#discussion_r559141634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/minijail/default.nix b/pkgs/tools/system/minijail/default.nix
> @@ -40,11 +40,11 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      ./platform2_preinstall.sh ${version} $out/include/chromeos
>  
> -    mkdir -p $out/lib/pkgconfig $out/include/chromeos $out/bin \

Those are probably also not indented.

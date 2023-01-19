From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmvg: 2.0 -> unstable-2022-12-30
Date: Thu, 19 Jan 2023 18:59:26 +0000
Message-ID: <211560.rc1081695156@nixpkgs.nixlore.dev>
In-Reply-To: <211560.patch.f015b5025ef5@nixpkgs.nixlore.dev>
References: <211560@nixpkgs.nixlore.dev> <211560.patch.f015b5025ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211560#discussion_r1081695156
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -40,11 +40,10 @@ stdenv.mkDerivation rec {
>    hardeningDisable = [ "all" ];
>  
>    meta = {
> -    broken = (stdenv.isLinux && stdenv.isAarch64);

Now it is broken on intel-darwin.

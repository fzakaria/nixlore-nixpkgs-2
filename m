From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limitcpu: init at 2.7
Date: Wed, 06 Jul 2022 15:34:28 +0000
Message-ID: <176139.rc914986156@nixpkgs.nixlore.dev>
In-Reply-To: <176139.rc906851020@nixpkgs.nixlore.dev>
References: <176139@nixpkgs.nixlore.dev> <176139.rc906851020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176139#discussion_r914986156
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/limitcpu/default.nix b/pkgs/tools/misc/limitcpu/default.nix
> @@ -0,0 +1,27 @@
> +{lib, stdenv, fetchurl}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "limitcpu";
> +  version = "2.7";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/limitcpu/${pname}-${version}.tar.gz";

Ah, right. Since I renamed it cpulimit->limitcpu.

From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrysalis: 0.12.0 -> 0.13.2
Date: Wed, 16 Aug 2023 06:11:07 +0000
Message-ID: <247183.rc1295420406@nixpkgs.nixlore.dev>
In-Reply-To: <247183.patch.c5cdffd40a12@nixpkgs.nixlore.dev>
References: <247183@nixpkgs.nixlore.dev> <247183.patch.c5cdffd40a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247183#discussion_r1295420406
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/chrysalis/default.nix b/pkgs/applications/misc/chrysalis/default.nix
> @@ -1,35 +1,42 @@
> [...]
> -    src = fetchurl {
> -      url = "https://github.com/keyboardio/${pname}/releases/download/v${version}/${pname}-${version}.AppImage";
> -      sha256 = "sha256-sQoEO1UII4Gbp7UbHCCyejsd94lkBbi93TH325EamFc=";
> -    };
> +  src = fetchurl {
> +    url =
> +      "https://github.com/${owner}/${pname}/releases/download/v${version}/${pname}-${version}-x64.AppImage";
> +    sha512 =

use SRI hash format (i.e., `hash = "...";`)

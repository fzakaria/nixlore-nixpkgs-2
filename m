From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashprint: init at 5.7.1
Date: Wed, 13 Sep 2023 21:14:39 +0000
Message-ID: <254428.rc1325084528@nixpkgs.nixlore.dev>
In-Reply-To: <254428.rc1325084065@nixpkgs.nixlore.dev>
References: <254428@nixpkgs.nixlore.dev> <254428.rc1325084065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254428#discussion_r1325084528
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flashprint/default.nix b/pkgs/applications/misc/flashprint/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "5.7.1";
> +
> +in stdenv.mkDerivation {
> +  pname = "flashprint";
> +  inherit version;
> +
> +  src = fetchurl {
> +    url = "http://www.ishare3d.com/3dapp/public/FlashPrint-5/FlashPrint/flashprint5_${version}_amd64.deb";

This does have the advantage of not having some obscure hash url like in #241474.

From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxotron: 2021-03-12 -> 2021-04-19
Date: Mon, 03 May 2021 09:39:29 +0000
Message-ID: <121581.rc624980033@nixpkgs.nixlore.dev>
In-Reply-To: <121581.patch.a2c66faabaf0@nixpkgs.nixlore.dev>
References: <121581@nixpkgs.nixlore.dev> <121581.patch.a2c66faabaf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121581#discussion_r624980033
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/foxotron/default.nix b/pkgs/applications/graphics/foxotron/default.nix
> @@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
>        Revision 2021 3D Graphics Competition.
>      '';
>      homepage = "https://github.com/Gargaj/Foxotron";
> -    license = licenses.publicDomain;
> +    license = licenses.unlicense;

Didn't notice [this link](https://github.com/Gargaj/Foxotron/blob/2021-04-19/LICENSE#L28) when I packaged it, everything else just refers to it as "public domain".

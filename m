From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xdg-utils: support cross compilation
Date: Fri, 04 Aug 2023 18:57:00 +0000
Message-ID: <246954.rc1284746989@nixpkgs.nixlore.dev>
In-Reply-To: <246954.patch.a227fd1fe78e@nixpkgs.nixlore.dev>
References: <246954@nixpkgs.nixlore.dev> <246954.patch.a227fd1fe78e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246954#discussion_r1284746989
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -48,6 +49,8 @@ stdenv.mkDerivation rec {
>    # just needed when built from git
>    nativeBuildInputs = [ libxslt docbook_xml_dtd_412 docbook_xsl xmlto w3m ];
>  
> +  buildInputs = [ bash ];

Suggest commenting why this is here to stop someone removing it because "it's in stdenv".

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiphos: 4.1.0 -> 4.2.1
Date: Wed, 12 Jan 2022 20:23:10 +0000
Message-ID: <154796.rc783417194@nixpkgs.nixlore.dev>
In-Reply-To: <154796.patch.7508d8228926@nixpkgs.nixlore.dev>
References: <154796@nixpkgs.nixlore.dev> <154796.patch.7508d8228926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154796#discussion_r783417194
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xiphos/default.nix b/pkgs/applications/misc/xiphos/default.nix
> @@ -5,40 +5,59 @@
> [...]
> +    yelp-tools # for yelp-build
> +  ];
>  
> -  prePatch = ''
> -    patchShebangs .;
> -  '';
> +  buildInputs = [
> +    python intltool docbook2x docbook_xml_dtd_412 libxslt cmake itstool

`cmake` is a `nativeBuildInputs`.

(IIRC itstool too.)

From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiphos: 4.1.0 -> 4.2.1
Date: Thu, 13 Jan 2022 12:25:55 +0000
Message-ID: <154796.rc783910791@nixpkgs.nixlore.dev>
In-Reply-To: <154796.rc783417194@nixpkgs.nixlore.dev>
References: <154796@nixpkgs.nixlore.dev> <154796.rc783417194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154796#discussion_r783910791
X-GitHub-Login: dasj19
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

I moved them to nativeBuildInputs

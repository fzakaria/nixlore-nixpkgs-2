From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidocpp: enable multiple outputs
Date: Fri, 03 Jun 2022 01:38:18 +0000
Message-ID: <175991.rc888544746@nixpkgs.nixlore.dev>
In-Reply-To: <175991.patch.134036f642a7@nixpkgs.nixlore.dev>
References: <175991@nixpkgs.nixlore.dev> <175991.patch.134036f642a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175991#discussion_r888544746
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdigidocpp/default.nix b/pkgs/development/libraries/libdigidocpp/default.nix
> @@ -17,10 +17,12 @@ stdenv.mkDerivation rec {
>      xml-security-c xsd zlib xalanc
>    ];
>  
> +  outputs = [ "out" "lib" "dev" "bin" ];

You might as well add "man" to split out digidoc-tool(1), no?

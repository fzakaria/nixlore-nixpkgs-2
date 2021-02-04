From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoc: set revdate
Date: Thu, 04 Feb 2021 03:41:34 +0000
Message-ID: <111572.rc569924541@nixpkgs.nixlore.dev>
In-Reply-To: <111572.rc569153293@nixpkgs.nixlore.dev>
References: <111572@nixpkgs.nixlore.dev> <111572.rc569153293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111572#discussion_r569924541
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
> @@ -262,6 +262,7 @@ stdenv.mkDerivation rec {
>      patchShebangs .
>  
>      sed -i -e "s,/etc/vim,,g" Makefile.in
> +    sed -i -e "s,python3 a2x.py,python3 a2x.py -a revdate=01/01/1980,g" Makefile.in

as requested...

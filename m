From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzip: drop unused 'texinfo' input
Date: Mon, 16 Jan 2023 16:46:15 +0000
Message-ID: <210727.rc1071432965@nixpkgs.nixlore.dev>
In-Reply-To: <210727.rc1071354442@nixpkgs.nixlore.dev>
References: <210727@nixpkgs.nixlore.dev> <210727.rc1071354442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210727#discussion_r1071432965
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lzip/default.nix b/pkgs/tools/compression/lzip/default.nix
> @@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
>    version = "1.23";
>    outputs = [ "out" "man" "info" ];
>  
> -  nativeBuildInputs = [ texinfo ];
> +  nativeBuildInputs = [ ];

Sounds reasonable! Proposed https://github.com/NixOS/nixpkgs/pull/211111 to clean it up.

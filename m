From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stunnel: Misc improvements
Date: Thu, 02 Feb 2023 18:45:18 +0000
Message-ID: <214210.rc1094938471@nixpkgs.nixlore.dev>
In-Reply-To: <214210.patch.1a41a44328b0@nixpkgs.nixlore.dev>
References: <214210@nixpkgs.nixlore.dev> <214210.patch.1a41a44328b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214210#discussion_r1094938471
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/stunnel/default.nix b/pkgs/tools/networking/stunnel/default.nix
> @@ -11,11 +16,21 @@ stdenv.mkDerivation rec {
>      # not the output of `nix-prefetch-url`
>    };
>  
> -  buildInputs = [ openssl ];
> +  outputs = [ "out" "doc" "man" ];

Should be above src and below version

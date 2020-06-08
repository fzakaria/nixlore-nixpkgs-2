From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SPAdes: add python dependency
Date: Mon, 08 Jun 2020 00:54:44 +0000
Message-ID: <89778.rc436419108@nixpkgs.nixlore.dev>
In-Reply-To: <89778.patch.3a65e29d4b1a@nixpkgs.nixlore.dev>
References: <89778@nixpkgs.nixlore.dev> <89778.patch.3a65e29d4b1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89778#discussion_r436419108
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/spades/default.nix b/pkgs/applications/science/biology/spades/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> -  buildInputs = [ zlib bzip2 ];
> +  buildInputs = [ zlib bzip2 python ];

Please use either `python2` or `python3`.

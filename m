From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] imagemagick: apply upstream patch to fix perlPackages.ImageMagick
Date: Thu, 27 Jan 2022 00:48:40 +0000
Message-ID: <156920.rc793167944@nixpkgs.nixlore.dev>
In-Reply-To: <156920.patch.cfe31f4f6a24@nixpkgs.nixlore.dev>
References: <156920@nixpkgs.nixlore.dev> <156920.patch.cfe31f4f6a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156920#discussion_r793167944
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/7.0.nix b/pkgs/applications/graphics/ImageMagick/7.0.nix
> @@ -27,6 +27,8 @@ stdenv.mkDerivation rec {
>      sha256 = "0r8zmk2cfmf09l94hqzfz4aspnzn178ggdbgm7w4hr0p864cbvc3";
>    };
>  
> +  patches = [ ./revert-075565e93c71bcaaabf0ce70b7d1060bccdf0020.patch ];

Was there an issue filed upstream about this? If so, could you please add a link to it in a comment above this patch?

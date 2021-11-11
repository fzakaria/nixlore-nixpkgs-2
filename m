From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgphoto2: fix cross
Date: Thu, 11 Nov 2021 20:31:57 +0000
Message-ID: <145266.rc747798951@nixpkgs.nixlore.dev>
In-Reply-To: <145266.patch.1a43010e4f70@nixpkgs.nixlore.dev>
References: <145266@nixpkgs.nixlore.dev> <145266.patch.1a43010e4f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145266#discussion_r747798951
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgphoto2/default.nix b/pkgs/development/libraries/libgphoto2/default.nix
> @@ -16,17 +18,17 @@ stdenv.mkDerivation rec {
> [...]
> -    pkg-config
>      gettext
>      libtool
>    ];
>  
>    buildInputs = [
>      libjpeg
> +    libtool

Might be useful to have this fact also in comment.

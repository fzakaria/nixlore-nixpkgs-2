From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html-tidy: fix cross-compilation
Date: Sun, 22 May 2022 12:26:38 +0000
Message-ID: <173736.rc878853800@nixpkgs.nixlore.dev>
In-Reply-To: <173736.rc878689301@nixpkgs.nixlore.dev>
References: <173736@nixpkgs.nixlore.dev> <173736.rc878689301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173736#discussion_r878853800
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/html-tidy/default.nix b/pkgs/tools/text/html-tidy/default.nix
> @@ -11,7 +11,14 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-ZMz0NySxzX2XHiqB8f5asvwjIG6kdIcq8Gb3EbAxBaU=";
>    };
>  
> -  nativeBuildInputs = [ cmake libxslt/*manpage*/ ];
> +  # https://github.com/htacg/tidy-html5/pull/1036

(unconditionally!)

From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Fri, 04 Jun 2021 15:49:08 +0000
Message-ID: <118921.rc645677067@nixpkgs.nixlore.dev>
In-Reply-To: <118921.rc642363446@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.rc642363446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r645677067
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/desktop-file-utils/default.nix b/pkgs/tools/misc/desktop-file-utils/default.nix
> @@ -4,7 +4,7 @@ with lib;
>  
>  stdenv.mkDerivation rec {
>    pname = "desktop-file-utils";
> -  version = "0.24";
> +  version = "0.26";
>  
>    src = fetchurl {
>      url = "https://www.freedesktop.org/software/${pname}/releases/${pname}-${version}.tar.xz";

Ok, let's reduce the scope to get this merged faster

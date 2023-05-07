From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: 0.9.21.1 -> 0.9.22
Date: Sun, 07 May 2023 19:17:09 +0000
Message-ID: <230496.rc1186901426@nixpkgs.nixlore.dev>
In-Reply-To: <230496.rc1186900843@nixpkgs.nixlore.dev>
References: <230496@nixpkgs.nixlore.dev> <230496.rc1186900843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230496#discussion_r1186901426
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/default.nix
> @@ -34,7 +34,7 @@ let
>    };
>  
>    xrdp = stdenv.mkDerivation rec {
> -    version = "0.9.21.1";
> +    version = "0.9.22";
>      pname = "xrdp";
>  
>      src = fetchFromGitHub {

Oh my, that's why I shouldn't do this stuff right after getting out of bed. Fixed now.
